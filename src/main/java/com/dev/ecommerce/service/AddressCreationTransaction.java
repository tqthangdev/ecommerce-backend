package com.dev.ecommerce.service;

import com.dev.ecommerce.dto.request.AddressRequest;
import com.dev.ecommerce.dto.response.AddressResponse;
import com.dev.ecommerce.entity.Address;
import com.dev.ecommerce.entity.AddressIdempotencyRecord;
import com.dev.ecommerce.entity.User;
import com.dev.ecommerce.exception.BusinessException;
import com.dev.ecommerce.exception.ResourceNotFoundException;
import com.dev.ecommerce.repository.AddressIdempotencyRepository;
import com.dev.ecommerce.repository.AddressRepository;
import com.dev.ecommerce.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tools.jackson.core.JacksonException;
import tools.jackson.databind.json.JsonMapper;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDateTime;
import java.util.HexFormat;
import java.util.Optional;
import java.util.regex.Pattern;
import java.util.stream.Stream;

@Service
@RequiredArgsConstructor
public class AddressCreationTransaction {

    static final String ENDPOINT = "/api/addresses";
    private static final int RETENTION_HOURS = 24;
    private static final Pattern KEY_PATTERN = Pattern.compile("[A-Za-z0-9._:-]{16,100}");

    private final AddressRepository addressRepository;
    private final AddressIdempotencyRepository idempotencyRepository;
    private final UserRepository userRepository;
    private final JsonMapper jsonMapper;

    @Transactional
    public AddressResponse create(Long userId, AddressRequest request, String idempotencyKey) {
        validateKey(idempotencyKey);
        String fingerprint = fingerprint(request);
        LocalDateTime now = LocalDateTime.now();

        Optional<AddressIdempotencyRecord> existing = idempotencyRepository
                .findByUserIdAndEndpointAndIdempotencyKey(userId, ENDPOINT, idempotencyKey);

        if (existing.isPresent()) {
            AddressIdempotencyRecord record = existing.get();
            if (record.getExpiresAt().isAfter(now)) {
                return replay(record, fingerprint);
            }
            idempotencyRepository.delete(record);
            idempotencyRepository.flush();
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));

        // Reserve the scoped key before touching the address rows. Concurrent
        // requests block on this unique insert; the winner commits the response,
        // while losers roll back before they can create an Address.
        AddressIdempotencyRecord record = new AddressIdempotencyRecord(
                userId,
                ENDPOINT,
                idempotencyKey,
                fingerprint,
                null,
                now.plusHours(RETENTION_HOURS)
        );
        idempotencyRepository.saveAndFlush(record);

        boolean shouldBeDefault = Boolean.TRUE.equals(request.getSetAsDefault())
                || addressRepository.countByUserId(userId) == 0;

        if (shouldBeDefault) {
            addressRepository.clearDefaultForUser(userId);
        }

        Address address = new Address(
                user,
                request.getRecipientName(),
                request.getPhone(),
                request.getProvinceCode(),
                request.getProvinceName(),
                request.getDistrictCode(),
                request.getDistrictName(),
                request.getWardCode(),
                request.getWardName(),
                request.getStreetAddress()
        );
        address.setDefaultAddress(shouldBeDefault);
        address.setLabel(request.getLabel());

        AddressResponse response = toResponse(addressRepository.saveAndFlush(address));
        record.setResponseBody(serialize(response));
        idempotencyRepository.saveAndFlush(record);
        return response;
    }

    @Transactional
    public AddressResponse createLegacy(Long userId, AddressRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User", userId));

        boolean shouldBeDefault = Boolean.TRUE.equals(request.getSetAsDefault())
                || addressRepository.countByUserId(userId) == 0;

        if (shouldBeDefault) {
            addressRepository.clearDefaultForUser(userId);
        }

        Address address = new Address(
                user,
                request.getRecipientName(),
                request.getPhone(),
                request.getProvinceCode(),
                request.getProvinceName(),
                request.getDistrictCode(),
                request.getDistrictName(),
                request.getWardCode(),
                request.getWardName(),
                request.getStreetAddress()
        );
        address.setDefaultAddress(shouldBeDefault);
        address.setLabel(request.getLabel());

        return toResponse(addressRepository.saveAndFlush(address));
    }

    @Transactional(readOnly = true)
    public Optional<AddressResponse> findReplay(Long userId, AddressRequest request, String idempotencyKey) {
        validateKey(idempotencyKey);
        return idempotencyRepository
                .findByUserIdAndEndpointAndIdempotencyKey(userId, ENDPOINT, idempotencyKey)
                .filter(record -> record.getExpiresAt().isAfter(LocalDateTime.now()))
                .map(record -> replay(record, fingerprint(request)));
    }

    private AddressResponse replay(AddressIdempotencyRecord record, String fingerprint) {
        if (!MessageDigest.isEqual(
                record.getRequestFingerprint().getBytes(StandardCharsets.US_ASCII),
                fingerprint.getBytes(StandardCharsets.US_ASCII))) {
            throw new BusinessException(
                    "Idempotency key was already used with a different address payload.",
                    HttpStatus.CONFLICT
            );
        }

        try {
            return jsonMapper.readValue(record.getResponseBody(), AddressResponse.class);
        } catch (JacksonException e) {
            throw new IllegalStateException("Unable to replay the stored address response.", e);
        }
    }

    private String serialize(AddressResponse response) {
        try {
            return jsonMapper.writeValueAsString(response);
        } catch (JacksonException e) {
            throw new IllegalStateException("Unable to store the address response for idempotency.", e);
        }
    }

    private String fingerprint(AddressRequest request) {
        String canonical = Stream.of(
                request.getRecipientName(),
                request.getPhone(),
                request.getProvinceCode(),
                request.getProvinceName(),
                request.getDistrictCode(),
                request.getDistrictName(),
                request.getWardCode(),
                request.getWardName(),
                request.getStreetAddress(),
                request.getSetAsDefault() == null ? null : request.getSetAsDefault().toString(),
                request.getLabel()
        ).map(value -> value == null ? "-1:" : value.length() + ":" + value)
                .reduce((left, right) -> left + "|" + right)
                .orElse("");

        try {
            return HexFormat.of().formatHex(
                    MessageDigest.getInstance("SHA-256").digest(canonical.getBytes(StandardCharsets.UTF_8))
            );
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 is not available.", e);
        }
    }

    private void validateKey(String key) {
        if (key == null || !KEY_PATTERN.matcher(key).matches()) {
            throw new BusinessException(
                    "X-Idempotency-Key must contain 16 to 100 URL-safe characters.",
                    HttpStatus.BAD_REQUEST
            );
        }
    }

    private AddressResponse toResponse(Address address) {
        return AddressResponse.builder()
                .id(address.getId())
                .recipientName(address.getRecipientName())
                .phone(address.getPhone())
                .provinceCode(address.getProvinceCode())
                .provinceName(address.getProvinceName())
                .districtCode(address.getDistrictCode())
                .districtName(address.getDistrictName())
                .wardCode(address.getWardCode())
                .wardName(address.getWardName())
                .streetAddress(address.getStreetAddress())
                .fullAddress(buildFullAddress(address))
                .defaultAddress(address.isDefaultAddress())
                .label(address.getLabel())
                .build();
    }

    private String buildFullAddress(Address address) {
        return address.getStreetAddress() + ", " +
                address.getWardName() + ", " +
                address.getDistrictName() + ", " +
                address.getProvinceName();
    }
}
