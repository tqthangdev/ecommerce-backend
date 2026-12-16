-- Apply VNĐ prices and primary product images after V17 has already been deployed.
-- V17 is immutable once applied by Flyway; keep its original checksum intact.

UPDATE product_variants AS variant
JOIN (
    SELECT 'APPLEWATCHSE-001' AS sku, 9975000.00 AS price
    UNION ALL
    SELECT 'APPLEWATCHSE-ALT-001' AS sku, 10773000.00 AS price
    UNION ALL
    SELECT 'SAMSUNGGALAX-002' AS sku, 22475000.00 AS price
    UNION ALL
    SELECT 'SAMSUNG4KSMA-003' AS sku, 12475000.00 AS price
    UNION ALL
    SELECT 'NIKEDUNKLOW-004' AS sku, 2875000.00 AS price
    UNION ALL
    SELECT 'NIKEDRIFITTR-005' AS sku, 875000.00 AS price
    UNION ALL
    SELECT 'NIKESPORTSWE-006' AS sku, 1875000.00 AS price
    UNION ALL
    SELECT 'IKEALACKSIDE-007' AS sku, 500000.00 AS price
    UNION ALL
    SELECT 'IKEARASKOGUT-008' AS sku, 1250000.00 AS price
    UNION ALL
    SELECT 'IKEAFARGKLAR-009' AS sku, 1000000.00 AS price
    UNION ALL
    SELECT 'IKEAFARGKLAR-ALT-009' AS sku, 1080000.00 AS price
    UNION ALL
    SELECT 'DEEPWORK-010' AS sku, 475000.00 AS price
    UNION ALL
    SELECT 'THEPSYCHOLOG-011' AS sku, 450000.00 AS price
    UNION ALL
    SELECT 'THEHOBBIT-012' AS sku, 375000.00 AS price
    UNION ALL
    SELECT 'SAMSUNGWIRELE-013' AS sku, 8725000.00 AS price
    UNION ALL
    SELECT 'APPLEAIRPODS-014' AS sku, 6225000.00 AS price
    UNION ALL
    SELECT 'SAMSUNGGALAX-015' AS sku, 5725000.00 AS price
    UNION ALL
    SELECT 'APPLEMACBOOK-016' AS sku, 27475000.00 AS price
    UNION ALL
    SELECT 'SAMSUNG27QHD-017' AS sku, 6975000.00 AS price
    UNION ALL
    SELECT 'SAMSUNG27QHD-ALT-017' AS sku, 7533000.00 AS price
    UNION ALL
    SELECT 'APPLEMAGICKE-018' AS sku, 2475000.00 AS price
    UNION ALL
    SELECT 'SAMSUNGT7POR-019' AS sku, 2975000.00 AS price
    UNION ALL
    SELECT 'NIKEAIRFORCE-020' AS sku, 2750000.00 AS price
    UNION ALL
    SELECT 'NIKEZOOMVOME-021' AS sku, 4000000.00 AS price
    UNION ALL
    SELECT 'NIKECLUBFLEE-022' AS sku, 1500000.00 AS price
    UNION ALL
    SELECT 'NIKEPROTRAIN-023' AS sku, 875000.00 AS price
    UNION ALL
    SELECT 'NIKEEVERYDAY-024' AS sku, 450000.00 AS price
    UNION ALL
    SELECT 'NIKEWINDRUNN-025' AS sku, 2500000.00 AS price
    UNION ALL
    SELECT 'NIKEWINDRUNN-ALT-025' AS sku, 2700000.00 AS price
    UNION ALL
    SELECT 'NIKEHERITAGE-026' AS sku, 1125000.00 AS price
    UNION ALL
    SELECT 'IKEAKALLAXSH-027' AS sku, 2225000.00 AS price
    UNION ALL
    SELECT 'IKEAPOANGARM-028' AS sku, 3225000.00 AS price
    UNION ALL
    SELECT 'IKEAMICKEDES-029' AS sku, 2475000.00 AS price
    UNION ALL
    SELECT 'IKEAMALMBEDF-030' AS sku, 6225000.00 AS price
    UNION ALL
    SELECT 'IKEAHEMNESSH-031' AS sku, 3725000.00 AS price
    UNION ALL
    SELECT 'IKEAFRIHETEN-032' AS sku, 14975000.00 AS price
    UNION ALL
    SELECT 'IKEABEKVAMST-033' AS sku, 625000.00 AS price
    UNION ALL
    SELECT 'IKEABEKVAMST-ALT-033' AS sku, 675000.00 AS price
    UNION ALL
    SELECT 'THEDESIGNOFE-034' AS sku, 500000.00 AS price
    UNION ALL
    SELECT 'CLEANCODE-035' AS sku, 875000.00 AS price
    UNION ALL
    SELECT 'THELEANSTART-036' AS sku, 475000.00 AS price
    UNION ALL
    SELECT 'SAPIENS-037' AS sku, 575000.00 AS price
    UNION ALL
    SELECT 'EDUCATED-038' AS sku, 425000.00 AS price
    UNION ALL
    SELECT 'THEALCHEMIST-039' AS sku, 400000.00 AS price
    UNION ALL
    SELECT 'THINKINGFAST-040' AS sku, 550000.00 AS price
    UNION ALL
    SELECT 'RESISTANCEBA-041' AS sku, 625000.00 AS price
    UNION ALL
    SELECT 'ADJUSTABLEKE-042' AS sku, 2225000.00 AS price
    UNION ALL
    SELECT 'PROYOGABLOCK-043' AS sku, 500000.00 AS price
    UNION ALL
    SELECT 'FOOTBALLTRAI-044' AS sku, 425000.00 AS price
    UNION ALL
    SELECT 'BASKETBALLSI-045' AS sku, 1000000.00 AS price
    UNION ALL
    SELECT 'RUNNINGHYDRA-046' AS sku, 750000.00 AS price
    UNION ALL
    SELECT 'FOAMROLLER45-047' AS sku, 575000.00 AS price
    UNION ALL
    SELECT 'FITNESSJUMPR-048' AS sku, 375000.00 AS price
    UNION ALL
    SELECT 'TRAININGGLOV-049' AS sku, 625000.00 AS price
    UNION ALL
    SELECT 'SPORTSWATERB-050' AS sku, 325000.00 AS price
) AS seed ON seed.sku = variant.sku
SET variant.price = seed.price;

-- Insert one shared primary image for each seeded product. Safe to rerun.
INSERT INTO product_images (
    product_id, variant_id, image_url, alt_text, display_order, is_primary
)
SELECT product.id, NULL, seed.image_url, product.name, 0, TRUE
FROM (
    SELECT 'apple-watch-series-10' AS product_slug, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-galaxy-tab-s10' AS product_slug, 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-4k-smart-monitor' AS product_slug, 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-dunk-low' AS product_slug, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-dri-fit-training-tee' AS product_slug, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-sportswear-hoodie' AS product_slug, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-lack-side-table' AS product_slug, 'https://images.unsplash.com/photo-1499933374294-4584851497cc?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-raskog-utility-cart' AS product_slug, 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-fargklar-dinnerware-set' AS product_slug, 'https://images.unsplash.com/photo-1490312278390-ab64016e0aa9?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'deep-work' AS product_slug, 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'the-psychology-of-money' AS product_slug, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'the-hobbit' AS product_slug, 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-wireless-anc-headphones' AS product_slug, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'apple-airpods-pro-2' AS product_slug, 'https://images.unsplash.com/photo-1606220945770-b5b6c2c55bf1?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-galaxy-buds3-pro' AS product_slug, 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'apple-macbook-air-13' AS product_slug, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-27-qhd-monitor' AS product_slug, 'https://images.unsplash.com/photo-1585792180666-f7347c490ee2?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'apple-magic-keyboard' AS product_slug, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'samsung-t7-portable-ssd' AS product_slug, 'https://images.unsplash.com/photo-1591488320449-011701bb6704?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-air-force-1' AS product_slug, 'https://images.unsplash.com/photo-1552346154-21d32810aba3?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-zoom-vomero-5' AS product_slug, 'https://images.unsplash.com/photo-1495555961986-6d4c1ecb7be3?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-club-fleece-joggers' AS product_slug, 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-pro-training-shorts' AS product_slug, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-everyday-cushioned-socks' AS product_slug, 'https://images.unsplash.com/photo-1582966772680-860e372bb558?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-windrunner-jacket' AS product_slug, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'nike-heritage-backpack' AS product_slug, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-kallax-shelf-unit' AS product_slug, 'https://images.unsplash.com/photo-1594620302200-9a762244a156?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-poang-armchair' AS product_slug, 'https://images.unsplash.com/photo-1503602642458-232111445657?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-micke-desk' AS product_slug, 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-malm-bed-frame' AS product_slug, 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-hemnes-shoe-cabinet' AS product_slug, 'https://images.unsplash.com/photo-1558997519-83ea9252edf8?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-friheten-sofa-bed' AS product_slug, 'https://images.unsplash.com/photo-1595428774223-ef52624120d2?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'ikea-bekvam-step-stool' AS product_slug, 'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'the-design-of-everyday-things' AS product_slug, 'https://images.unsplash.com/photo-1532012197267-da84d127e765?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'clean-code' AS product_slug, 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'the-lean-startup' AS product_slug, 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'sapiens' AS product_slug, 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'educated' AS product_slug, 'https://images.unsplash.com/photo-1491841550275-ad7854e35ca6?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'the-alchemist' AS product_slug, 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'thinking-fast-and-slow' AS product_slug, 'https://images.unsplash.com/photo-1491841550275-ad7854e35ca6?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'resistance-bands-set' AS product_slug, 'https://images.unsplash.com/photo-1579758629938-03607ccdbaba?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'adjustable-kettlebell-12kg' AS product_slug, 'https://images.unsplash.com/photo-1517963628607-235ccdd5476c?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'pro-yoga-block-set' AS product_slug, 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'football-training-cones-20-pack' AS product_slug, 'https://images.unsplash.com/photo-1522778119026-d647f0596c20?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'basketball-size-7' AS product_slug, 'https://images.unsplash.com/photo-1519861531473-9200262188bf?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'running-hydration-belt' AS product_slug, 'https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'foam-roller-45cm' AS product_slug, 'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'fitness-jump-rope' AS product_slug, 'https://images.unsplash.com/photo-1518611012118-696072aa579a?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'training-gloves' AS product_slug, 'https://images.unsplash.com/photo-1517963628607-235ccdd5476c?auto=format&fit=crop&w=900&q=80' AS image_url
    UNION ALL
    SELECT 'sports-water-bottle-1l' AS product_slug, 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=900&q=80' AS image_url
) AS seed
JOIN products AS product ON product.slug = seed.product_slug
WHERE NOT EXISTS (
    SELECT 1
    FROM product_images AS existing
    WHERE existing.product_id = product.id
      AND existing.variant_id IS NULL
      AND existing.image_url = seed.image_url
);
