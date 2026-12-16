package com.dev.ecommerce.config;

import com.dev.ecommerce.dto.response.CouponResponse;
import com.dev.ecommerce.dto.response.PromotionResponse;
import org.junit.jupiter.api.Test;
import org.springframework.data.redis.cache.RedisCache;
import org.springframework.data.redis.cache.RedisCacheManager;
import org.springframework.data.redis.connection.RedisConnectionFactory;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.mock;

/** Cached DTOs must survive a Redis write + read, otherwise every cache hit is an HTTP 500. */
class CacheSerializationTest {

    @Test
    void promotionListRoundTrips() {
        PromotionResponse promotion = PromotionResponse.builder()
                .id(1L)
                .name("Sale")
                .discountValue(new BigDecimal("10.00"))
                .startDate(LocalDateTime.of(2026, 1, 1, 0, 0))
                .active(true)
                .variantIds(new ArrayList<>(List.of(2L)))
                .build();

        assertRoundTrip(CacheConfig.CACHE_PROMOTIONS, new ArrayList<>(List.of(promotion)));
    }

    @Test
    void couponListRoundTrips() {
        CouponResponse coupon = CouponResponse.builder().id(1L).code("SALE10").build();

        assertRoundTrip(CacheConfig.CACHE_COUPONS, new ArrayList<>(List.of(coupon)));
    }

    private void assertRoundTrip(String cacheName, Object value) {
        RedisCacheManager manager = (RedisCacheManager) new CacheConfig()
                .cacheManager(mock(RedisConnectionFactory.class));
        manager.afterPropertiesSet();
        var pair = ((RedisCache) manager.getCache(cacheName))
                .getCacheConfiguration()
                .getValueSerializationPair();

        assertThat(pair.read(pair.write(value))).isEqualTo(value);
    }
}
