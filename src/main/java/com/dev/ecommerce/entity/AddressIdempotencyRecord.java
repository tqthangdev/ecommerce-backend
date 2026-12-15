package com.dev.ecommerce.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(
        name = "address_idempotency_records",
        uniqueConstraints = @UniqueConstraint(
                name = "uk_address_idempotency_scope",
                columnNames = {"user_id", "endpoint", "idempotency_key"}
        ),
        indexes = @Index(name = "idx_address_idempotency_expires", columnList = "expires_at")
)
public class AddressIdempotencyRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(nullable = false, length = 255)
    private String endpoint;

    @Column(name = "idempotency_key", nullable = false, length = 100)
    private String idempotencyKey;

    @Column(name = "request_fingerprint", nullable = false, length = 64)
    private String requestFingerprint;

    @Column(name = "response_body", columnDefinition = "TEXT")
    private String responseBody;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

    @Column(name = "expires_at", nullable = false)
    private LocalDateTime expiresAt;

    public AddressIdempotencyRecord(Long userId, String endpoint, String idempotencyKey,
                                    String requestFingerprint, String responseBody,
                                    LocalDateTime expiresAt) {
        this.userId = userId;
        this.endpoint = endpoint;
        this.idempotencyKey = idempotencyKey;
        this.requestFingerprint = requestFingerprint;
        this.responseBody = responseBody;
        this.createdAt = LocalDateTime.now();
        this.expiresAt = expiresAt;
    }
}
