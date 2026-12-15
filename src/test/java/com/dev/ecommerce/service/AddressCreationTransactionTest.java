package com.dev.ecommerce.service;

import com.dev.ecommerce.dto.request.AddressRequest;
import com.dev.ecommerce.dto.response.AddressResponse;
import com.dev.ecommerce.entity.Address;
import com.dev.ecommerce.entity.AddressIdempotencyRecord;
import com.dev.ecommerce.entity.User;
import com.dev.ecommerce.exception.BusinessException;
import com.dev.ecommerce.repository.AddressIdempotencyRepository;
import com.dev.ecommerce.repository.AddressRepository;
import com.dev.ecommerce.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import tools.jackson.databind.json.JsonMapper;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.lenient;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AddressCreationTransactionTest {

    @Mock
    private AddressRepository addressRepository;

    @Mock
    private AddressIdempotencyRepository idempotencyRepository;

    @Mock
    private UserRepository userRepository;

    private AddressCreationTransaction service;
    private final Map<String, AddressIdempotencyRecord> records = new HashMap<>();
    private final AtomicLong addressIds = new AtomicLong(100);

    @BeforeEach
    void setUp() {
        service = new AddressCreationTransaction(
                addressRepository,
                idempotencyRepository,
                userRepository,
                JsonMapper.builder().build()
        );

        User firstUser = new User("first@example.com", "password", "First User");
        firstUser.setId(1L);
        User secondUser = new User("second@example.com", "password", "Second User");
        secondUser.setId(2L);
        lenient().when(userRepository.findById(1L)).thenReturn(Optional.of(firstUser));
        lenient().when(userRepository.findById(2L)).thenReturn(Optional.of(secondUser));
        lenient().when(addressRepository.countByUserId(any())).thenReturn(0L);
        lenient().when(addressRepository.saveAndFlush(any(Address.class))).thenAnswer(invocation -> {
            Address address = invocation.getArgument(0);
            address.setId(addressIds.incrementAndGet());
            return address;
        });
        lenient().when(idempotencyRepository.findByUserIdAndEndpointAndIdempotencyKey(
                any(), anyString(), anyString())).thenAnswer(invocation ->
                Optional.ofNullable(records.get(scope(
                        invocation.getArgument(0), invocation.getArgument(1), invocation.getArgument(2)
                )))
        );
        lenient().when(idempotencyRepository.saveAndFlush(any(AddressIdempotencyRecord.class)))
                .thenAnswer(invocation -> {
                    AddressIdempotencyRecord record = invocation.getArgument(0);
                    records.put(scope(record.getUserId(), record.getEndpoint(), record.getIdempotencyKey()), record);
                    return record;
                });
    }

    @Test
    void firstRequestCreatesAddressAndReplayReturnsStoredResponse() {
        AddressRequest request = request("12 First Street");
        String key = "address-attempt-0001";

        AddressResponse first = service.create(1L, request, key);
        AddressResponse replay = service.create(1L, request, key);

        assertThat(replay).usingRecursiveComparison().isEqualTo(first);
        verify(addressRepository).saveAndFlush(any(Address.class));
        verify(idempotencyRepository, org.mockito.Mockito.times(2))
                .saveAndFlush(any(AddressIdempotencyRecord.class));
    }

    @Test
    void sameKeyWithChangedPayloadReturnsConflictWithoutCreatingAnotherAddress() {
        String key = "address-attempt-0002";
        service.create(1L, request("12 First Street"), key);

        assertThatThrownBy(() -> service.create(1L, request("99 Changed Street"), key))
                .isInstanceOfSatisfying(BusinessException.class, exception ->
                        assertThat(exception.getStatus()).isEqualTo(org.springframework.http.HttpStatus.CONFLICT));

        verify(addressRepository).saveAndFlush(any(Address.class));
    }

    @Test
    void sameKeyCanBeUsedIndependentlyByDifferentUsers() {
        String key = "address-attempt-0003";

        AddressResponse first = service.create(1L, request("12 First Street"), key);
        AddressResponse second = service.create(2L, request("12 First Street"), key);

        assertThat(second.getId()).isNotEqualTo(first.getId());
        verify(addressRepository, org.mockito.Mockito.times(2)).saveAndFlush(any(Address.class));
    }

    @Test
    void missingIdempotencyKeyUsesLegacyCreateWithoutReservingARecord() {
        AddressResponse response = service.createLegacy(1L, request("12 Legacy Street"));

        assertThat(response.getId()).isNotNull();
        verify(addressRepository).saveAndFlush(any(Address.class));
        verify(idempotencyRepository, never()).saveAndFlush(any(AddressIdempotencyRecord.class));
    }

    @Test
    void rejectsMalformedIdempotencyKeys() {
        assertThatThrownBy(() -> service.create(1L, request("12 First Street"), "short"))
                .isInstanceOf(BusinessException.class);
        verify(addressRepository, never()).saveAndFlush(any(Address.class));
    }

    private String scope(Long userId, String endpoint, String key) {
        return userId + "|" + endpoint + "|" + key;
    }

    private AddressRequest request(String streetAddress) {
        AddressRequest request = new AddressRequest();
        request.setRecipientName("Test Recipient");
        request.setPhone("0901234567");
        request.setProvinceCode("01");
        request.setProvinceName("Ha Noi");
        request.setDistrictCode("001");
        request.setDistrictName("Ba Dinh");
        request.setWardCode("00001");
        request.setWardName("Phuc Xa");
        request.setStreetAddress(streetAddress);
        request.setSetAsDefault(true);
        request.setLabel("Home");
        return request;
    }
}
