-- Additional catalog seed: 50 products with 55 variants.
-- Uses existing category/brand slugs; stable slugs and SKUs make reruns idempotent.

INSERT INTO products (
    name, slug, description, is_active, is_featured, category_id, brand_id
)
SELECT seed.name, seed.slug, seed.description, TRUE, seed.is_featured,
       category.id, brand.id
FROM (
    SELECT 'Apple Watch Series 10' AS name, 'apple-watch-series-10' AS slug,
           'Advanced smartwatch with fitness tracking and a bright always-on display.' AS description, 'electronics' AS category_slug,
           'apple' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Samsung Galaxy Tab S10' AS name, 'samsung-galaxy-tab-s10' AS slug,
           'Premium Android tablet for work, entertainment, and creative tasks.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Samsung 4K Smart Monitor' AS name, 'samsung-4k-smart-monitor' AS slug,
           'Sharp 4K display for productivity, streaming, and everyday computing.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Dunk Low' AS name, 'nike-dunk-low' AS slug,
           'Everyday low-top sneakers with a clean classic silhouette.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Nike Dri-FIT Training Tee' AS name, 'nike-dri-fit-training-tee' AS slug,
           'Lightweight moisture-wicking training shirt for daily workouts.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Sportswear Hoodie' AS name, 'nike-sportswear-hoodie' AS slug,
           'Soft fleece hoodie designed for comfortable everyday wear.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA LACK Side Table' AS name, 'ikea-lack-side-table' AS slug,
           'Minimal lightweight side table for living rooms and bedrooms.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA RÅSKOG Utility Cart' AS name, 'ikea-raskog-utility-cart' AS slug,
           'Compact rolling utility cart with three convenient storage tiers.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'IKEA FÄRGKLAR Dinnerware Set' AS name, 'ikea-fargklar-dinnerware-set' AS slug,
           'Simple durable stoneware dinnerware for everyday meals.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Deep Work' AS name, 'deep-work' AS slug,
           'Cal Newport explains how focused work creates meaningful results.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'The Psychology of Money' AS name, 'the-psychology-of-money' AS slug,
           'Timeless lessons on wealth, behavior, and making better financial decisions.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'The Hobbit' AS name, 'the-hobbit' AS slug,
           'J.R.R. Tolkien’s classic fantasy adventure through Middle-earth.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Samsung Wireless ANC Headphones' AS name, 'samsung-wireless-anc-headphones' AS slug,
           'Wireless noise-cancelling headphones with immersive sound.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Apple AirPods Pro 2' AS name, 'apple-airpods-pro-2' AS slug,
           'Wireless earbuds with active noise cancellation and adaptive audio.' AS description, 'electronics' AS category_slug,
           'apple' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Samsung Galaxy Buds3 Pro' AS name, 'samsung-galaxy-buds3-pro' AS slug,
           'Premium wireless earbuds with high-fidelity audio.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Apple MacBook Air 13' AS name, 'apple-macbook-air-13' AS slug,
           'Lightweight laptop for everyday productivity and travel.' AS description, 'electronics' AS category_slug,
           'apple' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Samsung 27-inch QHD Monitor' AS name, 'samsung-27-qhd-monitor' AS slug,
           'QHD monitor for crisp work and entertainment.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Apple Magic Keyboard' AS name, 'apple-magic-keyboard' AS slug,
           'Compact wireless keyboard for a clean desktop setup.' AS description, 'electronics' AS category_slug,
           'apple' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Samsung T7 Portable SSD' AS name, 'samsung-t7-portable-ssd' AS slug,
           'Portable solid-state storage for files and backups.' AS description, 'electronics' AS category_slug,
           'samsung' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Air Force 1' AS name, 'nike-air-force-1' AS slug,
           'Iconic low-top sneakers for everyday outfits.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Nike Zoom Vomero 5' AS name, 'nike-zoom-vomero-5' AS slug,
           'Comfort-focused sneakers with a layered retro design.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Club Fleece Joggers' AS name, 'nike-club-fleece-joggers' AS slug,
           'Soft fleece joggers for relaxed everyday comfort.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Pro Training Shorts' AS name, 'nike-pro-training-shorts' AS slug,
           'Stretch training shorts designed for gym sessions.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Everyday Cushioned Socks' AS name, 'nike-everyday-cushioned-socks' AS slug,
           'Cushioned crew socks for daily training and casual wear.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Windrunner Jacket' AS name, 'nike-windrunner-jacket' AS slug,
           'Lightweight wind-resistant jacket with a classic chevron design.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Nike Heritage Backpack' AS name, 'nike-heritage-backpack' AS slug,
           'Everyday backpack with a spacious main compartment.' AS description, 'fashion' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA KALLAX Shelf Unit' AS name, 'ikea-kallax-shelf-unit' AS slug,
           'Modular shelving unit for books, storage boxes, and decor.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'IKEA POÄNG Armchair' AS name, 'ikea-poang-armchair' AS slug,
           'Classic lounge chair with a supportive bentwood frame.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA MICKE Desk' AS name, 'ikea-micke-desk' AS slug,
           'Compact desk with practical cable management.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA MALM Bed Frame' AS name, 'ikea-malm-bed-frame' AS slug,
           'Minimal bed frame with a clean contemporary profile.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA HEMNES Shoe Cabinet' AS name, 'ikea-hemnes-shoe-cabinet' AS slug,
           'Space-saving shoe cabinet for an organized entryway.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'IKEA FRIHETEN Sofa Bed' AS name, 'ikea-friheten-sofa-bed' AS slug,
           'Versatile sofa that converts into a comfortable bed.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'IKEA BEKVÄM Step Stool' AS name, 'ikea-bekvam-step-stool' AS slug,
           'Solid wood step stool for everyday household tasks.' AS description, 'home' AS category_slug,
           'ikea' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'The Design of Everyday Things' AS name, 'the-design-of-everyday-things' AS slug,
           'Don Norman explores how thoughtful design makes products easier to use.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Clean Code' AS name, 'clean-code' AS slug,
           'A practical guide to writing readable and maintainable software.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'The Lean Startup' AS name, 'the-lean-startup' AS slug,
           'A framework for building and testing new business ideas.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Sapiens' AS name, 'sapiens' AS slug,
           'A broad history of humankind and the forces that shaped society.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Educated' AS name, 'educated' AS slug,
           'A memoir about family, education, and personal transformation.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'The Alchemist' AS name, 'the-alchemist' AS slug,
           'A philosophical adventure about following a personal dream.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Thinking, Fast and Slow' AS name, 'thinking-fast-and-slow' AS slug,
           'Daniel Kahneman examines two systems that shape human thought.' AS description, 'books' AS category_slug,
           'penguin' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Resistance Bands Set' AS name, 'resistance-bands-set' AS slug,
           'Set of resistance bands for strength and mobility workouts.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Adjustable Kettlebell 12kg' AS name, 'adjustable-kettlebell-12kg' AS slug,
           'Space-saving adjustable kettlebell for home strength training.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Nike Pro Yoga Block Set' AS name, 'pro-yoga-block-set' AS slug,
           'Pair of supportive foam blocks for yoga and stretching.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Football Training Cones 20 Pack' AS name, 'football-training-cones-20-pack' AS slug,
           'Bright training cones for drills and field exercises.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Basketball Size 7' AS name, 'basketball-size-7' AS slug,
           'Durable indoor and outdoor basketball for recreational play.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, TRUE AS is_featured
    UNION ALL
    SELECT 'Nike Running Hydration Belt' AS name, 'running-hydration-belt' AS slug,
           'Lightweight waist belt for carrying essentials on runs.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Foam Roller 45cm' AS name, 'foam-roller-45cm' AS slug,
           'Textured foam roller for warm-up and post-workout recovery.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Fitness Jump Rope' AS name, 'fitness-jump-rope' AS slug,
           'Adjustable speed rope for cardio and conditioning workouts.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Training Gloves' AS name, 'training-gloves' AS slug,
           'Padded workout gloves for grip and hand protection.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
    UNION ALL
    SELECT 'Nike Sports Water Bottle 1L' AS name, 'sports-water-bottle-1l' AS slug,
           'Reusable one-litre bottle for training and daily hydration.' AS description, 'sports' AS category_slug,
           'nike' AS brand_slug, FALSE AS is_featured
) AS seed
JOIN categories AS category ON category.slug = seed.category_slug
JOIN brands AS brand ON brand.slug = seed.brand_slug
WHERE NOT EXISTS (
    SELECT 1 FROM products existing WHERE existing.slug = seed.slug
);

INSERT INTO product_variants (
    product_id, sku, color, size, price, stock_quantity, is_active
)
SELECT product.id, seed.sku, seed.color, seed.size, seed.price,
       seed.stock_quantity, TRUE
FROM (
    SELECT 'apple-watch-series-10' AS product_slug, 'APPLEWATCHSE-001' AS sku,
           'Black' AS color, '128GB' AS size, 399.00 AS price, 12 AS stock_quantity
    UNION ALL
    SELECT 'apple-watch-series-10' AS product_slug, 'APPLEWATCHSE-ALT-001' AS sku,
           'White' AS color, '128GB' AS size, 430.92 AS price, 8 AS stock_quantity
    UNION ALL
    SELECT 'samsung-galaxy-tab-s10' AS product_slug, 'SAMSUNGGALAX-002' AS sku,
           'White' AS color, '256GB' AS size, 899.00 AS price, 19 AS stock_quantity
    UNION ALL
    SELECT 'samsung-4k-smart-monitor' AS product_slug, 'SAMSUNG4KSMA-003' AS sku,
           'Gray' AS color, 'Standard' AS size, 499.00 AS price, 26 AS stock_quantity
    UNION ALL
    SELECT 'nike-dunk-low' AS product_slug, 'NIKEDUNKLOW-004' AS sku,
           'Navy' AS color, 'M' AS size, 115.00 AS price, 33 AS stock_quantity
    UNION ALL
    SELECT 'nike-dri-fit-training-tee' AS product_slug, 'NIKEDRIFITTR-005' AS sku,
           'Black' AS color, 'L' AS size, 35.00 AS price, 40 AS stock_quantity
    UNION ALL
    SELECT 'nike-sportswear-hoodie' AS product_slug, 'NIKESPORTSWE-006' AS sku,
           'White' AS color, '42' AS size, 75.00 AS price, 47 AS stock_quantity
    UNION ALL
    SELECT 'ikea-lack-side-table' AS product_slug, 'IKEALACKSIDE-007' AS sku,
           'Gray' AS color, NULL AS size, 19.99 AS price, 54 AS stock_quantity
    UNION ALL
    SELECT 'ikea-raskog-utility-cart' AS product_slug, 'IKEARASKOGUT-008' AS sku,
           'Navy' AS color, NULL AS size, 49.99 AS price, 61 AS stock_quantity
    UNION ALL
    SELECT 'ikea-fargklar-dinnerware-set' AS product_slug, 'IKEAFARGKLAR-009' AS sku,
           'Black' AS color, NULL AS size, 39.99 AS price, 13 AS stock_quantity
    UNION ALL
    SELECT 'ikea-fargklar-dinnerware-set' AS product_slug, 'IKEAFARGKLAR-ALT-009' AS sku,
           'White' AS color, NULL AS size, 43.19 AS price, 9 AS stock_quantity
    UNION ALL
    SELECT 'deep-work' AS product_slug, 'DEEPWORK-010' AS sku,
           NULL AS color, 'Paperback' AS size, 18.99 AS price, 20 AS stock_quantity
    UNION ALL
    SELECT 'the-psychology-of-money' AS product_slug, 'THEPSYCHOLOG-011' AS sku,
           NULL AS color, 'Paperback' AS size, 17.99 AS price, 27 AS stock_quantity
    UNION ALL
    SELECT 'the-hobbit' AS product_slug, 'THEHOBBIT-012' AS sku,
           NULL AS color, 'Paperback' AS size, 14.99 AS price, 34 AS stock_quantity
    UNION ALL
    SELECT 'samsung-wireless-anc-headphones' AS product_slug, 'SAMSUNGWIRELE-013' AS sku,
           'Black' AS color, '128GB' AS size, 349.00 AS price, 41 AS stock_quantity
    UNION ALL
    SELECT 'apple-airpods-pro-2' AS product_slug, 'APPLEAIRPODS-014' AS sku,
           'White' AS color, '256GB' AS size, 249.00 AS price, 48 AS stock_quantity
    UNION ALL
    SELECT 'samsung-galaxy-buds3-pro' AS product_slug, 'SAMSUNGGALAX-015' AS sku,
           'Gray' AS color, 'Standard' AS size, 229.00 AS price, 55 AS stock_quantity
    UNION ALL
    SELECT 'apple-macbook-air-13' AS product_slug, 'APPLEMACBOOK-016' AS sku,
           'Navy' AS color, '128GB' AS size, 1099.00 AS price, 62 AS stock_quantity
    UNION ALL
    SELECT 'samsung-27-qhd-monitor' AS product_slug, 'SAMSUNG27QHD-017' AS sku,
           'Black' AS color, '256GB' AS size, 279.00 AS price, 14 AS stock_quantity
    UNION ALL
    SELECT 'samsung-27-qhd-monitor' AS product_slug, 'SAMSUNG27QHD-ALT-017' AS sku,
           'White' AS color, '256GB' AS size, 301.32 AS price, 10 AS stock_quantity
    UNION ALL
    SELECT 'apple-magic-keyboard' AS product_slug, 'APPLEMAGICKE-018' AS sku,
           'White' AS color, 'Standard' AS size, 99.00 AS price, 21 AS stock_quantity
    UNION ALL
    SELECT 'samsung-t7-portable-ssd' AS product_slug, 'SAMSUNGT7POR-019' AS sku,
           'Gray' AS color, '128GB' AS size, 119.00 AS price, 28 AS stock_quantity
    UNION ALL
    SELECT 'nike-air-force-1' AS product_slug, 'NIKEAIRFORCE-020' AS sku,
           'Navy' AS color, 'L' AS size, 110.00 AS price, 35 AS stock_quantity
    UNION ALL
    SELECT 'nike-zoom-vomero-5' AS product_slug, 'NIKEZOOMVOME-021' AS sku,
           'Black' AS color, '42' AS size, 160.00 AS price, 42 AS stock_quantity
    UNION ALL
    SELECT 'nike-club-fleece-joggers' AS product_slug, 'NIKECLUBFLEE-022' AS sku,
           'White' AS color, 'M' AS size, 60.00 AS price, 49 AS stock_quantity
    UNION ALL
    SELECT 'nike-pro-training-shorts' AS product_slug, 'NIKEPROTRAIN-023' AS sku,
           'Gray' AS color, 'L' AS size, 35.00 AS price, 56 AS stock_quantity
    UNION ALL
    SELECT 'nike-everyday-cushioned-socks' AS product_slug, 'NIKEEVERYDAY-024' AS sku,
           'Navy' AS color, '42' AS size, 18.00 AS price, 63 AS stock_quantity
    UNION ALL
    SELECT 'nike-windrunner-jacket' AS product_slug, 'NIKEWINDRUNN-025' AS sku,
           'Black' AS color, 'M' AS size, 100.00 AS price, 15 AS stock_quantity
    UNION ALL
    SELECT 'nike-windrunner-jacket' AS product_slug, 'NIKEWINDRUNN-ALT-025' AS sku,
           'White' AS color, 'M' AS size, 108.00 AS price, 11 AS stock_quantity
    UNION ALL
    SELECT 'nike-heritage-backpack' AS product_slug, 'NIKEHERITAGE-026' AS sku,
           'White' AS color, 'L' AS size, 45.00 AS price, 22 AS stock_quantity
    UNION ALL
    SELECT 'ikea-kallax-shelf-unit' AS product_slug, 'IKEAKALLAXSH-027' AS sku,
           'Gray' AS color, NULL AS size, 89.00 AS price, 29 AS stock_quantity
    UNION ALL
    SELECT 'ikea-poang-armchair' AS product_slug, 'IKEAPOANGARM-028' AS sku,
           'Navy' AS color, NULL AS size, 129.00 AS price, 36 AS stock_quantity
    UNION ALL
    SELECT 'ikea-micke-desk' AS product_slug, 'IKEAMICKEDES-029' AS sku,
           'Black' AS color, NULL AS size, 99.00 AS price, 43 AS stock_quantity
    UNION ALL
    SELECT 'ikea-malm-bed-frame' AS product_slug, 'IKEAMALMBEDF-030' AS sku,
           'White' AS color, NULL AS size, 249.00 AS price, 50 AS stock_quantity
    UNION ALL
    SELECT 'ikea-hemnes-shoe-cabinet' AS product_slug, 'IKEAHEMNESSH-031' AS sku,
           'Gray' AS color, NULL AS size, 149.00 AS price, 57 AS stock_quantity
    UNION ALL
    SELECT 'ikea-friheten-sofa-bed' AS product_slug, 'IKEAFRIHETEN-032' AS sku,
           'Navy' AS color, NULL AS size, 599.00 AS price, 64 AS stock_quantity
    UNION ALL
    SELECT 'ikea-bekvam-step-stool' AS product_slug, 'IKEABEKVAMST-033' AS sku,
           'Black' AS color, NULL AS size, 24.99 AS price, 16 AS stock_quantity
    UNION ALL
    SELECT 'ikea-bekvam-step-stool' AS product_slug, 'IKEABEKVAMST-ALT-033' AS sku,
           'White' AS color, NULL AS size, 26.99 AS price, 12 AS stock_quantity
    UNION ALL
    SELECT 'the-design-of-everyday-things' AS product_slug, 'THEDESIGNOFE-034' AS sku,
           NULL AS color, 'Paperback' AS size, 19.99 AS price, 23 AS stock_quantity
    UNION ALL
    SELECT 'clean-code' AS product_slug, 'CLEANCODE-035' AS sku,
           NULL AS color, 'Paperback' AS size, 34.99 AS price, 30 AS stock_quantity
    UNION ALL
    SELECT 'the-lean-startup' AS product_slug, 'THELEANSTART-036' AS sku,
           NULL AS color, 'Paperback' AS size, 18.99 AS price, 37 AS stock_quantity
    UNION ALL
    SELECT 'sapiens' AS product_slug, 'SAPIENS-037' AS sku,
           NULL AS color, 'Paperback' AS size, 22.99 AS price, 44 AS stock_quantity
    UNION ALL
    SELECT 'educated' AS product_slug, 'EDUCATED-038' AS sku,
           NULL AS color, 'Paperback' AS size, 16.99 AS price, 51 AS stock_quantity
    UNION ALL
    SELECT 'the-alchemist' AS product_slug, 'THEALCHEMIST-039' AS sku,
           NULL AS color, 'Paperback' AS size, 15.99 AS price, 58 AS stock_quantity
    UNION ALL
    SELECT 'thinking-fast-and-slow' AS product_slug, 'THINKINGFAST-040' AS sku,
           NULL AS color, 'Paperback' AS size, 21.99 AS price, 65 AS stock_quantity
    UNION ALL
    SELECT 'resistance-bands-set' AS product_slug, 'RESISTANCEBA-041' AS sku,
           'Black' AS color, '12kg' AS size, 24.99 AS price, 17 AS stock_quantity
    UNION ALL
    SELECT 'adjustable-kettlebell-12kg' AS product_slug, 'ADJUSTABLEKE-042' AS sku,
           'White' AS color, '1L' AS size, 89.00 AS price, 24 AS stock_quantity
    UNION ALL
    SELECT 'pro-yoga-block-set' AS product_slug, 'PROYOGABLOCK-043' AS sku,
           'Gray' AS color, 'Standard' AS size, 19.99 AS price, 31 AS stock_quantity
    UNION ALL
    SELECT 'football-training-cones-20-pack' AS product_slug, 'FOOTBALLTRAI-044' AS sku,
           'Navy' AS color, '12kg' AS size, 16.99 AS price, 38 AS stock_quantity
    UNION ALL
    SELECT 'basketball-size-7' AS product_slug, 'BASKETBALLSI-045' AS sku,
           'Black' AS color, '1L' AS size, 39.99 AS price, 45 AS stock_quantity
    UNION ALL
    SELECT 'running-hydration-belt' AS product_slug, 'RUNNINGHYDRA-046' AS sku,
           'White' AS color, 'Standard' AS size, 29.99 AS price, 52 AS stock_quantity
    UNION ALL
    SELECT 'foam-roller-45cm' AS product_slug, 'FOAMROLLER45-047' AS sku,
           'Gray' AS color, '12kg' AS size, 22.99 AS price, 59 AS stock_quantity
    UNION ALL
    SELECT 'fitness-jump-rope' AS product_slug, 'FITNESSJUMPR-048' AS sku,
           'Navy' AS color, '1L' AS size, 14.99 AS price, 66 AS stock_quantity
    UNION ALL
    SELECT 'training-gloves' AS product_slug, 'TRAININGGLOV-049' AS sku,
           'Black' AS color, 'Standard' AS size, 24.99 AS price, 18 AS stock_quantity
    UNION ALL
    SELECT 'sports-water-bottle-1l' AS product_slug, 'SPORTSWATERB-050' AS sku,
           'White' AS color, '12kg' AS size, 12.99 AS price, 25 AS stock_quantity
) AS seed
JOIN products AS product ON product.slug = seed.product_slug
WHERE NOT EXISTS (
    SELECT 1 FROM product_variants existing WHERE existing.sku = seed.sku
);
