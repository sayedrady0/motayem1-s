INSERT INTO users (id, name, email, password, role, avatar, bio, is_active, created_at, updated_at) VALUES
('00000000-0000-0000-0000-000000000001', 'مدير النظام', 'admin@newsportal.com', 'hashed_pass', 'admin', NULL, NULL, TRUE, '2026-03-17 23:44:07', '2026-03-17 23:44:07'),
('00000000-0000-0000-0000-000000000002', 'محمد أحمد', 'editor@newsportal.com', 'hashed_pass', 'editor', NULL, NULL, TRUE, '2026-03-17 23:44:07', '2026-03-17 23:44:07')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name, email = EXCLUDED.email, password = EXCLUDED.password, role = EXCLUDED.role, is_active = EXCLUDED.is_active;

INSERT INTO categories (id, name, slug, description, color, icon, parent_id, order_index, created_at) VALUES
(1, 'سياسة', 'politics', NULL, '#dc2626', NULL, NULL, 0, '2026-03-17 23:44:07'),
(2, 'اقتصاد', 'economy', NULL, '#16a34a', NULL, NULL, 0, '2026-03-17 23:44:07'),
(3, 'رياضة', 'sports', NULL, '#2563eb', NULL, NULL, 0, '2026-03-17 23:44:07'),
(4, 'تكنولوجيا', 'tech', NULL, '#7c3aed', NULL, NULL, 0, '2026-03-17 23:44:07'),
(5, 'صحة', 'health', NULL, '#0891b2', NULL, NULL, 0, '2026-03-17 23:44:07'),
(6, 'فن وثقافة', 'culture', NULL, '#d97706', NULL, NULL, 0, '2026-03-17 23:44:07')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name, slug = EXCLUDED.slug, description = EXCLUDED.description;

INSERT INTO articles (id, title, slug, excerpt, content, cover_image, author_id, category_id, status, is_breaking, is_featured, views_count, reading_time, published_at, created_at, updated_at) VALUES
('32b29d38-5b95-46d0-aed0-a25789489358', 'Testing Live Data', 'live-test', 'Summary of the live test article.
', '', NULL, '00000000-0000-0000-0000-000000000001', NULL, 'published', FALSE, FALSE, 10, 1, '2026-03-18 00:20:21', '2026-03-18 00:20:21', '2026-03-18 02:08:27')
ON CONFLICT (id) DO UPDATE SET title = EXCLUDED.title, content = EXCLUDED.content, category_id = EXCLUDED.category_id, status = EXCLUDED.status;

