package com.dev.ecommerce.dto.response;

import com.dev.ecommerce.entity.enums.PromotionDiscountType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * Cached in Redis (see PromotionService#list), so it needs a no-args constructor
 * for Jackson to rebuild it on a cache hit. Without it every cache hit is an HTTP 500.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PromotionResponse {
    private Long id;
    private String name;
    private String description;
    private PromotionDiscountType discountType;
    private BigDecimal discountValue;
    private BigDecimal maxDiscountAmount;
    private LocalDateTime startDate;
    private LocalDateTime endDate;
    private boolean active;
    private boolean expired;
    private List<Long> variantIds;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
