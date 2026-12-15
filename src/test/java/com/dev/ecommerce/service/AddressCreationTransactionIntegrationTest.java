package com.dev.ecommerce.service;

import com.dev.ecommerce.AbstractIntegrationTest;
import com.dev.ecommerce.dto.request.AddressRequest;
import com.dev.ecommerce.dto.response.AddressResponse;
import com.dev.ecommerce.entity.User;
import com.dev.ecommerce.exception.BusinessException;
import com.dev.ecommerce.repository.AddressRepository;
import com.dev.ecommerce.repository.UserRepository;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIf;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@SpringBootTest
@EnabledIf("com.dev.ecommerce.support.DockerConditions#isAvailable")
class AddressCreationTransactionIntegrationTest extends AbstractIntegrationTest {

    @Autowired
    private AddressService addressService;

    @Autowired
    private AddressRepository addressRepository;

    @Autowired
    private UserRepository userRepository;

    private User user;

    @BeforeEach
    void setUp() {
        user = userRepository.saveAndFlush(
                new User("address-idempotency-" + UUID.randomUUID() + "@example.com",
                        "test-password", "Address Test User")
        );
    }

    @AfterEach
    void tearDown() {
        if (user != null && user.getId() != null) {
            userRepository.deleteById(user.getId());
        }
    }

    @Test
    void firstRequestCreatesAddressAndReplayReturnsOriginalResponse() {
        AddressRequest request = request("12 First Street");
        String key = UUID.randomUUID().toString();

        AddressResponse first = addressService.create(user.getId(), request, key);
        AddressResponse replay = addressService.create(user.getId(), request, key);

        assertThat(first.getId()).isNotNull();
        assertThat(replay.getId()).isEqualTo(first.getId());
        assertThat(replay).usingRecursiveComparison().isEqualTo(first);
        assertThat(addressRepository.countByUserId(user.getId())).isEqualTo(1);
    }

    @Test
    void sameKeyWithDifferentPayloadReturnsConflictWithoutCreatingAnotherAddress() {
        String key = UUID.randomUUID().toString();
        addressService.create(user.getId(), request("12 First Street"), key);

        assertThatThrownBy(() ->
                addressService.create(user.getId(), request("99 Changed Street"), key))
                .isInstanceOfSatisfying(BusinessException.class, exception ->
                        assertThat(exception.getStatus()).isEqualTo(org.springframework.http.HttpStatus.CONFLICT));

        assertThat(addressRepository.countByUserId(user.getId())).isEqualTo(1);
    }

    @Test
    void sameKeyIsIsolatedByAuthenticatedUser() {
        String key = UUID.randomUUID().toString();
        User anotherUser = userRepository.saveAndFlush(
                new User("address-idempotency-other-" + UUID.randomUUID() + "@example.com",
                        "test-password", "Another Address Test User")
        );

        try {
            AddressResponse first = addressService.create(user.getId(), request("12 First Street"), key);
            AddressResponse second = addressService.create(
                    anotherUser.getId(), request("12 First Street"), key);

            assertThat(second.getId()).isNotEqualTo(first.getId());
            assertThat(addressRepository.countByUserId(user.getId())).isEqualTo(1);
            assertThat(addressRepository.countByUserId(anotherUser.getId())).isEqualTo(1);
        } finally {
            userRepository.deleteById(anotherUser.getId());
        }
    }

    @Test
    void concurrentRequestsWithSameKeyCreateOnlyOneAddress() throws Exception {
        String key = UUID.randomUUID().toString();
        AddressRequest request = request("12 Concurrent Street");
        int requestCount = 8;
        ExecutorService executor = Executors.newFixedThreadPool(requestCount);
        CountDownLatch ready = new CountDownLatch(requestCount);
        CountDownLatch start = new CountDownLatch(1);

        try {
            List<Future<AddressResponse>> futures = new ArrayList<>();
            for (int i = 0; i < requestCount; i++) {
                futures.add(executor.submit(() -> {
                    ready.countDown();
                    start.await();
                    return addressService.create(user.getId(), request, key);
                }));
            }

            ready.await();
            start.countDown();

            List<AddressResponse> responses = new ArrayList<>();
            for (Future<AddressResponse> future : futures) {
                responses.add(future.get());
            }

            assertThat(responses).hasSize(requestCount);
            assertThat(responses).extracting(AddressResponse::getId).containsOnly(responses.get(0).getId());
            assertThat(addressRepository.countByUserId(user.getId())).isEqualTo(1);
        } finally {
            executor.shutdownNow();
        }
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
