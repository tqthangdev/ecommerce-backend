-- Address creation idempotency is scoped by user and operation.
-- A replay stores the original response so a lost HTTP response can be recovered.
CREATE TABLE address_idempotency_records (
    id                    BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id               BIGINT NOT NULL,
    endpoint              VARCHAR(255) NOT NULL,
    idempotency_key       VARCHAR(100) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    request_fingerprint   CHAR(64) NOT NULL,
    response_body         TEXT,
    created_at            DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at            DATETIME NOT NULL,
    CONSTRAINT fk_address_idempotency_user
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT uk_address_idempotency_scope
        UNIQUE (user_id, endpoint, idempotency_key),
    INDEX idx_address_idempotency_expires (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
