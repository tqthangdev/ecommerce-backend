package com.dev.ecommerce.repository;

import com.dev.ecommerce.entity.AddressIdempotencyRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.Optional;

@Repository
public interface AddressIdempotencyRepository extends JpaRepository<AddressIdempotencyRecord, Long> {

    Optional<AddressIdempotencyRecord> findByUserIdAndEndpointAndIdempotencyKey(
            Long userId, String endpoint, String idempotencyKey);

    @Modifying
    @Query("DELETE FROM AddressIdempotencyRecord r WHERE r.expiresAt < :now")
    int deleteExpiredRecords(@Param("now") LocalDateTime now);
}
