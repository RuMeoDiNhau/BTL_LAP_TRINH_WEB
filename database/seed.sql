-- ============================================================================
-- DỰ ÁN: DECOR E-COMMERCE
-- FILE : database/seed.sql
-- DBMS : MySQL 8.0 / MariaDB 10.4+
-- MÔ TẢ : Dữ liệu mẫu cho decor_db (tài khoản, danh mục, sản phẩm, cấu hình, bài viết, nội dung trang, FAQ).
-- LƯU Ý : Dùng INSERT IGNORE nên có thể chạy lại nhiều lần mà không bị lỗi
--         trùng khóa và KHÔNG ghi đè dữ liệu đã tồn tại trong CSDL.
--         Phải import database/schema.sql trước khi chạy file này.
-- ============================================================================

USE `decor_db`;

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;
SET time_zone = '+07:00';


-- ============================================================================
-- 1. TÀI KHOẢN MẶC ĐỊNH
--    Admin    : admin@decor.vn    / admin123
--    Customer : customer@decor.vn / 123456
--    (Mật khẩu bên dưới được băm bằng password_hash(..., PASSWORD_BCRYPT))
-- ============================================================================
INSERT IGNORE INTO `users`
    (`full_name`, `email`, `password_hash`, `phone`, `avatar`, `role`, `status`)
VALUES
    ('Quản trị viên', 'admin@decor.vn',
     '$2y$10$Yu2iYGmSEciAfClA1/EGnOiSomhonEIy1GH3P/9.qhjA5OC6nUOp.',
     '0901234567', NULL, 'admin', 'active'),
    ('Khách hàng', 'customer@decor.vn',
     '$2y$10$Ff46XLBpen7ZfRvBWjAOd.yZjdFAxBVqxJEhzyXpRptQ3G4LNHOjO',
     '0912345678', NULL, 'member', 'active');


-- ============================================================================
-- 2. DANH MỤC SẢN PHẨM GỐC (parent_id = NULL)
-- ============================================================================
INSERT IGNORE INTO `categories` (`parent_id`, `name`, `slug`, `image`)
VALUES
    (NULL, 'Trang trí phòng khách', 'trang-tri-phong-khach', NULL),
    (NULL, 'Trang trí phòng ngủ',   'trang-tri-phong-ngu',   NULL),
    (NULL, 'Đồ trang trí nội thất', 'do-trang-tri-noi-that', NULL);


-- ============================================================================
-- 3. CẤU HÌNH WEBSITE CƠ BẢN
-- ============================================================================
INSERT IGNORE INTO `settings` (`setting_key`, `setting_value`)
VALUES
    ('site_name', 'DECOR E-COMMERCE'),
    ('phone',     '0901234567'),
    ('email',     'contact@decor.vn'),
    ('address',   '123 Nguyễn Văn Cừ, Phường Cửa Nam, Quận Hoàn Kiếm, Hà Nội'),
    ('comment_moderation', '0');


-- ============================================================================
-- 4. BÀI VIẾT / TIN TỨC MẪU (PHẦN #4)
-- ============================================================================
INSERT IGNORE INTO `posts`
    (`author_id`, `title`, `slug`, `summary`, `content`, `thumbnail`, `meta_title`, `meta_description`, `meta_keywords`, `status`, `views`)
VALUES
    (1, '7 Xu hướng bài trí phòng khách tối giản ấm cúng năm 2026', 'xu-huong-phong-khach-toi-gian-2026',
     'Kết hợp tông màu đá ấm, sofa vải bố tự nhiên và ánh sáng gián tiếp giúp không gian tiếp khách rộng rãi và sang trọng hơn.',
     '<p>Phong cách tối giản năm 2026 chuyển dịch mạnh sang bảng màu <strong>Warm Minimalism</strong> gồm kem sữa, xám đá và nâu gỗ sồi.</p><h2>1. Ưu tiên chất liệu tự nhiên</h2><p>Sofa bọc vải linen dệt thô và bàn trà gỗ nguyên khối giúp phòng khách giữ được cảm giác gần gũi.</p><blockquote>Ít đồ đạc hơn nhưng mỗi món đồ đều có câu chuyện về chất liệu và tỉ lệ chuẩn xác.</blockquote>',
     'assets/images/posts/post-1.svg', '7 Xu hướng phòng khách tối giản 2026', 'Bí quyết bài trí phòng khách tối giản ấm cúng với tông màu đá ấm và gỗ tự nhiên.', 'phòng khách tối giản, decor 2026, nội thất', 'published', 1248),
    (1, 'Cách chọn đèn thả bàn ăn chuẩn tỷ lệ và nhiệt độ màu', 'chon-den-tha-ban-an-chuan-ty-le',
     'Hướng dẫn tính chiều cao treo đèn, đường kính chao đèn theo chiều dài bàn ăn giúp bữa cơm gia đình thêm ấm áp.',
     '<p>Ánh sáng trên bàn ăn nên chọn chỉ số hoàn màu <strong>CRI &ge; 90</strong> và nhiệt độ màu 2700K–3000K.</p><h2>Khoảng cách treo đèn lý tưởng</h2><p>Đáy chao đèn nên cách mặt bàn ăn từ 75cm đến 85cm để ánh sáng tập trung xuống mặt bàn.</p>',
     'assets/images/posts/post-2.svg', 'Chọn đèn thả bàn ăn chuẩn tỷ lệ', 'Hướng dẫn chọn chiều cao treo đèn và nhiệt độ màu cho bàn ăn gia đình.', 'đèn thả bàn ăn, ánh sáng nội thất', 'published', 980),
    (1, 'Phân biệt gỗ sồi tự nhiên và gỗ óc chó khi chọn nội thất', 'phan-biet-go-soi-va-go-oc-cho',
     'So sánh vân gỗ, độ bền, khả năng chống cong vênh và mức chi phí giữa hai dòng gỗ được ưa chuộng nhất hiện nay.',
     '<p>Gỗ sồi nổi bật với sắc vàng sáng trẻ trung; trong khi gỗ óc chó mang sắc nâu trầm sang trọng cùng vân cuộn xoáy độc bản.</p>',
     'assets/images/posts/post-3.svg', 'So sánh gỗ sồi và gỗ óc chó', 'Phân biệt chi tiết gỗ sồi tự nhiên và gỗ óc chó khi mua đồ nội thất.', 'gỗ sồi, gỗ óc chó, nội thất gỗ', 'published', 1520),
    (1, 'Bí quyết thiết kế phòng ngủ phong cách Bắc Âu dễ ngủ sâu', 'thiet-ke-phong-ngu-bac-au-thu-gian',
     'Từ cách chọn rèm 2 lớp cản sáng, ga giường cotton thoáng khí đến việc bố trí tab đầu giường gọn gàng.',
     '<p>Phòng ngủ chuẩn Bắc Âu đặt sự thư thái lên hàng đầu thông qua bảng màu trung tính dịu mắt và ánh sáng tự nhiên dồi dào.</p>',
     'assets/images/posts/post-4.svg', 'Thiết kế phòng ngủ Bắc Âu', 'Gợi ý bố trí phòng ngủ phong cách Scandinavian giúp ngủ sâu và thư giãn.', 'phòng ngủ bắc âu, scandinavian', 'published', 845),
    (1, '5 Mẹo bố trí kệ sách kiêm vách ngăn cho căn hộ dưới 60m2', 'toi-uu-ke-sach-cho-can-ho-nho',
     'Giải pháp phân chia không gian thông minh không cần xây tường bí bách, vừa tăng diện tích lưu trữ vừa tạo điểm nhấn decor.',
     '<p>Kệ sách khung mảnh không hậu lưng giúp ánh sáng vẫn xuyên qua giữa phòng khách và góc làm việc.</p>',
     'assets/images/posts/post-5.svg', 'Bố trí kệ sách cho căn hộ nhỏ', '5 mẹo dùng kệ sách làm vách ngăn thông minh cho chung cư dưới 60m2.', 'kệ sách, căn hộ nhỏ, vách ngăn', 'published', 712),
    (1, 'Top 6 loại cây xanh nội thất dễ chăm sóc, lọc không khí tốt', 'cay-xanh-noi-that-de-cham-soc',
     'Gợi ý các loài cây chịu bóng râm tốt như Bàng Singapore, Trầu bà lá xẻ, Lưỡi hổ cùng cách chọn chậu gốm đồng bộ.',
     '<p>Một chậu cây xanh đặt ở góc tường trống hoặc cạnh sofa mang lại sức sống tức thì và làm mềm kiến trúc trong nhà.</p>',
     'assets/images/posts/post-6.svg', 'Top 6 cây xanh nội thất dễ chăm', 'Các loại cây xanh trong nhà dễ chăm sóc và lọc không khí hiệu quả.', 'cây xanh nội thất, chậu gốm decor', 'published', 1105),
    (1, 'Nên chọn sofa vải bố hay sofa da cho gia đình có trẻ nhỏ?', 'chon-sofa-vai-hay-sofa-da',
     'Đánh giá thực tế độ thoáng mát, khả năng vệ sinh vết bẩn và tuổi thọ trung bình của từng loại bọc sofa.',
     '<p>Sofa da dễ lau nước đổ nhưng cần dưỡng định kỳ; sofa vải nỉ chống thấm thế hệ mới có thể tháo vỏ giặt máy tiện lợi.</p>',
     'assets/images/posts/post-1.svg', 'Chọn sofa vải hay sofa da', 'So sánh sofa vải bố và sofa da cho gia đình có trẻ nhỏ.', 'sofa vải, sofa da, phòng khách', 'published', 640),
    (1, 'Nguyên tắc chọn kích thước và phối màu thảm trải sàn phòng khách', 'phoi-mau-tham-trai-san-phong-khach',
     'Tránh lỗi chọn thảm quá nhỏ khiến khu vực tiếp khách bị rời rạc; cách cân bằng họa tiết thảm với rèm cửa.',
     '<p>Tối thiểu hai chân trước của ghế sofa phải đặt lên trên mép thảm để toàn bộ cụm bàn ghế liên kết thành một khối.</p>',
     'assets/images/posts/post-4.svg', 'Chọn thảm trải sàn phòng khách', 'Nguyên tắc chọn kích thước và phối màu thảm trải sàn chuẩn đẹp.', 'thảm trải sàn, decor phòng khách', 'draft', 0),
    (1, 'Thiết kế góc làm việc tại nhà gọn gàng và tăng tập trung', 'decor-goc-lam-viec-tai-nha',
     'Bố trí bàn gỗ gần cửa sổ, khay giấu dây điện thông minh và đèn bàn chống lóa cho người làm việc từ xa.',
     '<p>Đặt màn hình vuông góc với cửa sổ giúp tận dụng ánh sáng tự nhiên mà không bị chói màn hình vào buổi trưa.</p>',
     'assets/images/posts/post-5.svg', 'Decor góc làm việc tại nhà', 'Cách bố trí góc làm việc tại nhà gọn gàng, đẹp và tối ưu năng suất.', 'góc làm việc, bàn gỗ, decor', 'draft', 0);


-- ============================================================================
-- 5. BÌNH LUẬN MẪU (PHẦN #4)
-- ============================================================================
INSERT IGNORE INTO `comments` (`id`, `post_id`, `user_id`, `content`, `status`)
VALUES
    (1, 1, 2, 'Bài viết rất chi tiết! Mình vừa áp dụng cách phân tầng ánh sáng 3000K cho góc sofa, phòng nhìn ấm hẳn lên.', 'approved'),
    (2, 1, 2, 'Phòng khách rộng khoảng 18m2 thì nên chọn sofa dài bao nhiêu để không bị chật ạ?', 'pending'),
    (3, 2, 2, 'Mình rất thích gợi ý khoảng cách treo đèn 75–85cm, cảm ơn Decor đã chia sẻ.', 'approved'),
    (4, 3, 2, 'Gỗ sồi sơn lau dầu có bị ngả màu sau 3 năm sử dụng không shop?', 'pending'),
    (5, 3, 2, 'Bình luận quảng cáo không liên quan nội dung bài viết.', 'hidden');


-- ============================================================================
-- 6. NỘI DUNG TRANG ABOUT & FAQ (PHẦN #2)
--    page_contents có UNIQUE(page_key, section_key).
-- ============================================================================
-- ===== #2 About/FAQ =====
INSERT IGNORE INTO `page_contents`
    (`page_key`, `section_key`, `title`, `content`, `image`, `sort_order`)
VALUES
    -- Trang About
    ('about', 'hero', 'Về chúng tôi', NULL, 'assets/images/about-banner.jpg', 0),
    ('about', 'intro_1', NULL,
     'DECOR là điểm đến dành cho những ai yêu thích không gian sống đẹp và thoải mái.',
     NULL, 1),
    ('about', 'intro_2', NULL,
     'Chúng tôi tin rằng mỗi chi tiết nhỏ đều góp phần tạo nên một ngôi nhà thư giãn và ấm cúng hơn.',
     NULL, 2),
    ('about', 'intro_3', NULL,
     'Đội ngũ của chúng tôi luôn lắng nghe trước và đồng hành cùng bạn từ ý tưởng đầu tiên đến từng chi tiết cuối cùng.',
     NULL, 3),
    ('about', 'journey', 'Khởi đầu hành trình',
     'DECOR bắt đầu từ một mong muốn giản dị: mang những ý tưởng trang trí tinh tế đến với mọi ngôi nhà. Chúng tôi không ngừng học hỏi và lắng nghe để mỗi sản phẩm, mỗi gợi ý đều phù hợp với nhịp sống hiện đại.',
     'assets/images/post-thumbnail-1.jpg', 4),
    ('about', 'who_we_are', 'Chúng tôi là ai?',
     'Chúng tôi là những người yêu nội thất, mong muốn mang đến cho mỗi căn phòng sự ấm áp và dễ sống hơn. DECOR làm việc bằng sự tận tâm, cởi mở và tôn trọng lựa chọn của từng khách hàng.',
     'assets/images/post-thumbnail-2.jpg', 5),
    ('about', 'testimonial_1', 'Khách hàng DECOR',
     'Lời tư vấn nhẹ nhàng và dễ áp dụng; tôi thấy mình được lắng nghe từ đầu đến cuối.',
     NULL, 6),
    ('about', 'testimonial_2', 'Đối tác DECOR',
     'Những gợi ý nhỏ nhưng tinh tế giúp phòng khách của tôi gọn gàng hơn hẳn.',
     NULL, 7),
    ('about', 'testimonial_3', 'Người yêu trang trí nhà',
     'Tôi thích cách DECOR chú ý đến chất liệu và cảm giác sử dụng hằng ngày.',
     NULL, 8),
    ('about', 'testimonial_4', 'Thành viên cộng đồng DECOR',
     'Sự hỗ trợ sau khi mua hàng khiến tôi hoàn toàn yên tâm khi chọn DECOR.',
     NULL, 9),
    ('about', 'feature_1', 'Đặt lịch hẹn',
     'Đặt lịch tư vấn để chúng tôi hỗ trợ bạn chi tiết hơn.',
     NULL, 10),
    ('about', 'feature_2', 'Nhận hàng tại cửa hàng',
     'Chọn sản phẩm và nhận trực tiếp tại cửa hàng của chúng tôi.',
     NULL, 11),
    ('about', 'feature_3', 'Đóng gói quà tặng',
     'Món quà nào cũng được gói bằng sự cẩn trọng và tinh tế.',
     NULL, 12),
    ('about', 'feature_4', 'Trả hàng miễn phí toàn cầu',
     'Trả hàng dễ dàng theo chính sách chung của chúng tôi.',
     NULL, 13),
    ('about', 'seo', 'Về DECOR | DECOR',
     'Tìm hiểu về DECOR, người bạn đồng hành trong trang trí và nội thất nhà ở.',
     NULL, 99),

    -- Trang FAQ
    ('faq', 'hero', 'Câu hỏi thường gặp', NULL, 'assets/images/faq-banner.jpg', 0),
    ('faq', 'intro', 'Các câu hỏi thường gặp',
     'Dưới đây là những câu hỏi chúng tôi nhận được nhiều nhất. Nếu chưa tìm thấy câu trả lời, hãy liên hệ để được hỗ trợ.',
     NULL, 1),
    ('faq', 'ask', 'Đặt câu hỏi cho chúng tôi',
     'Bạn cũng có thể gửi tin nhắn bên dưới — chúng tôi luôn sẵn lòng giúp đỡ.',
     NULL, 2),
    ('faq', 'seo', 'Câu hỏi thường gặp | DECOR',
     'Giải đáp các câu hỏi thường gặp về lựa chọn sản phẩm, giao hàng, trả hàng và thanh toán tại DECOR.',
     NULL, 99);


-- ============================================================================
-- 7. CÂU HỎI THƯỜNG GẶP MẪU (PHẦN #2 — id cố định 1..9)
-- ============================================================================
INSERT IGNORE INTO `faqs`
    (`id`, `question`, `answer`, `sort_order`, `is_active`)
VALUES
    (1, 'Tôi có cần tư vấn trước khi chọn sản phẩm không?',
     'Bạn chỉ cần mô tả không gian và sở thích của mình. Chúng tôi sẽ gợi ý những lựa chọn phù hợp nhất.',
     1, 1),
    (2, 'DECOR có hỗ trợ thiết kế phòng không?',
     'Có. Chúng tôi sẵn sàng trao đổi ý tưởng, bảng màu và cách bố trí để không gian của bạn hài hòa hơn.',
     2, 1),
    (3, 'Tôi có thể xem mẫu sản phẩm ở đâu?',
     'Bạn có thể xem các sản phẩm được giới thiệu trên website hoặc liên hệ để biết thêm chi tiết.',
     3, 1),
    (4, 'Thời gian giao hàng được thông báo thế nào?',
     'Chúng tôi sẽ thống nhất thông tin giao hàng rõ ràng trước khi bạn xác nhận lựa chọn.',
     4, 1),
    (5, 'Tôi có thể đổi hoặc trả hàng không?',
     'Chúng tôi mong bạn hài lòng với sản phẩm. Nếu có vấn đề phát sinh, hãy liên hệ để được hướng dẫn theo chính sách chung.',
     5, 1),
    (6, 'Thông tin cá nhân của tôi được xử lý ra sao?',
     'Thông tin bạn cung cấp chỉ dùng để hỗ trợ và liên hệ với bạn. Chúng tôi không chuyển cho bên thứ ba khi chưa có sự đồng ý.',
     6, 1),
    (7, 'Có những phương thức thanh toán nào?',
     'Chúng tôi hỗ trợ các phương thức thanh toán phổ biến và sẽ xác nhận chi tiết khi bạn hoàn tất đơn hàng.',
     7, 1),
    (8, 'Tôi nên làm gì khi sản phẩm hết hàng?',
     'Hãy liên hệ để chúng tôi báo khi có lựa chọn tương tự phù hợp với nhu cầu của bạn.',
     8, 1),
    (9, 'Tôi có thể gửi góp ý hoặc khiếu nại ở đâu?',
     'Chúng tôi trân trọng mọi ý kiến. Bạn chỉ cần để lại tin nhắn và chúng tôi sẽ phản hồi sớm nhất có thể.',
     9, 1);


-- ============================================================================
-- 8. SẢN PHẨM MẪU (PHẦN #3)
--    Tra danh mục theo slug. Giữ thông tin và tồn kho của sản phẩm đã có.
-- ============================================================================
INSERT IGNORE INTO products (category_id, name, slug, description, price, sale_price, stock, thumbnail)
SELECT c.id, demo.name, demo.slug, demo.description, demo.price, demo.sale_price, demo.stock,
       CONCAT('decor-template/decor/images/', demo.image_file)
FROM (
    SELECT 'do-trang-tri-noi-that' AS category_slug, 'Ghế cam Terra' AS name, 'ghe-cam-terra' AS slug,
           'Ghế đúc màu cam với tay vịn vuông, hợp với không gian mang tông trung tính.' AS description,
           1590000 AS price, 1290000 AS sale_price, 14 AS stock, 'product-portrait-thumbnail-1.jpg' AS image_file
    UNION ALL SELECT 'do-trang-tri-noi-that', 'Ghế vàng Amber', 'ghe-vang-amber',
           'Mặt ghế cong màu vàng mù tạt và khung thanh mảnh cho góc ăn nhỏ.', 990000, NULL, 0, 'product-portrait-thumbnail-3.jpg'
    UNION ALL SELECT 'trang-tri-phong-khach', 'Ghế đệm xám Slate', 'ghe-dem-xam-slate',
           'Ghế đệm vải xám với lưng tựa cao, phù hợp cho góc đọc sách.', 2490000, 2190000, 8, 'product-portrait-thumbnail-4.jpg'
    UNION ALL SELECT 'do-trang-tri-noi-that', 'Ghế bar Onyx', 'ghe-bar-onyx',
           'Ghế đen chân gỗ có thanh gác chân, dùng cho đảo bếp hoặc bàn cao.', 1190000, NULL, 16, 'product2.jpg'
    UNION ALL SELECT 'trang-tri-phong-ngu', 'Ghế bập bênh Mộc', 'ghe-bap-benh-moc',
           'Ghế bập bênh gỗ tông mật ong cho góc thư giãn cạnh cửa sổ.', 2790000, 2490000, 9, 'product1.jpg'
    UNION ALL SELECT 'trang-tri-phong-ngu', 'Giường bọc vải Dune', 'giuong-boc-vai-dune',
           'Khung giường thấp, đầu giường bọc vải xám nâu và đường nét gọn gàng.', 8990000, NULL, 6, 'product-thumb-11.jpg'
    UNION ALL SELECT 'do-trang-tri-noi-that', 'Ghế chân gỗ Cloud', 'ghe-chan-go-cloud',
           'Mặt ghế trắng ôm nhẹ phần lưng, phối chân gỗ tự nhiên.', 1290000, 1090000, 20, 'product-portrait-thumbnail-2.jpg'
    UNION ALL SELECT 'trang-tri-phong-khach', 'Kệ thấp Sồi', 'ke-thap-soi',
           'Kệ gỗ màu sáng có ngăn mở, dùng để đặt sách và đồ trang trí.', 3290000, NULL, 12, 'product-thumb-12.jpg'
    UNION ALL SELECT 'trang-tri-phong-khach', 'Sofa vải Linen', 'sofa-vai-linen',
           'Sofa đệm sáng màu, chân gỗ thấp phù hợp với phòng khách nhỏ.', 7990000, 6990000, 10, 'product-thumbnail-1.jpg'
) AS demo
JOIN categories c ON c.slug = demo.category_slug;


-- ============================================================================
-- KẾT THÚC FILE
-- ============================================================================
