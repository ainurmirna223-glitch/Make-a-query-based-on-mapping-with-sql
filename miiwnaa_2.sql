--'Saya, Mirna Ainur Mustika Putri, dengan NIM L0225005,
--bersumpah demi Tuhan YME bahwa saya mengerjakan soal ujian ini berdasarkan
--hasil pencarian dan pemikiran saya sendiri dan tidak berkonsultasi pada teman lain
--melalui media apapun, ataupun mencari jawaban menggunakan bantuan AI. Saya siap
--menerima sanksi moral dan konsekuensi apapun apabila saya terbukti melanggar
--sumpah tersebut'


INSERT INTO users (user_id, email, name, phone_number) VALUES 
(1, 'nisa@student.uns.ac.id', 'Istiqomah', '081234567890'),
(2, 'ucup@student.uns.ac.id', 'Yusuf', '081987654321'),
(3, 'razan@student.uns.ac.id', 'Razan', NULL),
(4, 'ronald@student.uns.ac.id', 'Pram', '081299998888'),
(5, 'mahes@student.uns.ac.id', 'Mahes', '085711112222'),
(6, 'fajar@student.uns.ac.id', 'Fajar', NULL),
(7, 'gita@student.uns.ac.id', 'Gita', '081344445555'),
(8, 'hendra@student.uns.ac.id', 'Hendra', '089677778888'),
(9, 'inda@student.uns.ac.id', 'Indah', NULL),
(10, 'joko@student.uns.ac.id', 'Joko', '082133334444'),
(11, 'kiki@student.uns.ac.id', 'Kiki', '087855556666'),
(12, 'lestari@student.uns.ac.id', 'Lestari', NULL),
(13, 'miko@student.uns.ac.id', 'Miko', '081266667777');


INSERT INTO categories (category_id, category_name) VALUES
--kategori
(1, 'Elektronik'),
(2, 'Pakaian'),
(3, 'Buku'),
(4, 'Kesehatan & Kecantikan'),
(5, 'Olahraga'),
(6, 'Makanan & Minuman'),
(7, 'Perlengkapan Rumah'),
(8, 'Alat Tulis Kantor'),
(9, 'Mainan & Hobi'),
(10, 'Otomotif'),
(11, 'Aksesoris'),
(12, 'Fotografi'),
(13, 'Musik');

INSERT INTO products (product_id, category_id, product_name, price) VALUES
--produk
(1, 1, 'Mechanical Keyboard', 750000.00),
(2, 2, 'Jaket BEM', 150000.00),
(3, 3, 'Buku Sains Data', 120000.00),
(4, 4, 'Tabir Surya SPF 50', 85000.00),
(5, 5, 'Matras Yoga Premium', 210000.00),
(6, 6, 'Kopi Susu Literan', 65000.00),
(7, 7, 'Lampu Meja LED', 125000.00),
(8, 8, 'Buku Catatan Spiral A5', 25000.00),
(9, 9, 'Action Figure Anime', 450000.00),
(10, 10, 'Oli Mesin Matik 1L', 70000.00),
(11, 11, 'Kacamata Hitam UV', 180000.00),
(12, 12, 'Tripod Kamera Portable', 320000.00),
(13, 13, 'Gitar Akustik Pemula', 600000.00);


INSERT INTO vouchers (voucher_id, voucher_code, discount_percent) VALUES
--voucher
(1, 'FATISDA26', 15.00),
(2, 'LENTERA10', 10.00),
(3, 'PROMONULL', NULL),
(4, 'UNSJUARA', 20.00),
(5, 'MABA2026', 25.00),
(6, 'GAJIANSERU', 5.00),
(7, 'DISKONHEBOH', NULL),
(8, 'FREEONGKIR', 12.00),
(9, 'WEEKENDKEREN', 15.00),
(10, 'CASHBACKPOL', 8.00),
(11, 'BULANTUA', 30.00),
(12, 'MAHASISWA', 18.00),
(13, 'VOUCHERZ', NULL);

INSERT INTO orders (order_id, user_id, voucher_id, order_date) VALUES
--orders
(101, 1, 1, '2026-06-25 10:30:00'),
(102, 2, NULL, '2026-06-25 14:15:00'),
(103, 3, 2, '2026-06-26 09:00:00'),
(104, 4, 4, '2026-06-26 10:00:00'),
(105, 5, NULL, '2026-06-26 11:15:00'),
(106, 6, 5, '2026-06-26 12:30:00'),
(107, 7, 6, '2026-06-26 13:45:00'),
(108, 8, NULL, '2026-06-26 14:00:00'),
(109, 9, 8, '2026-06-26 15:20:00'),
(110, 10, 9, '2026-06-26 16:10:00'),
(111, 11, NULL, '2026-06-26 17:05:00'),
(112, 12, 11, '2026-06-26 18:30:00'),
(113, 13, 12, '2026-06-26 19:45:00');


INSERT INTO order_details (order_id, product_id, quantity) VALUES
--detail-order
(101, 1, 1),
(101, 3, 2),
(102, 2, 1),
(103, 1, 1),
(104, 4, 2),
(104, 8, 3),
(105, 5, 1),
(106, 13, 1),
(107, 6, 4),
(108, 7, 2),
(109, 9, 1),
(110, 11, 1),
(110, 12, 1),
(113, 10, 2);



INSERT INTO payments (payment_id, order_id, payment_method, amount_paid )VALUES
--pembayaran
(1, 101, 'QRIS', 841500.00),
(2, 102, 'Transfer Bank', 150000.00),
(3, 103, 'Gopay', 675000.00),
(4, 104, 'QRIS', 196000.00),
(5, 105, 'Transfer Bank', 210000.00),
(6, 106, 'ShopeePay', 450000.00),
(7, 107, 'QRIS', 247000.00),
(8, 108, 'Transfer Bank', 250000.00),
(9, 109, 'Gopay', 396000.00),
(10, 110, 'QRIS', 425000.00),
(11, 111, 'Transfer Bank', 180000.00),
(12, 112, 'ShopeePay', 224000.00);


INSERT INTO shipping (shipping_id, order_id, address, status)VALUES
--shipping
(1, 101, 'Jl. Ir. Sutami No.36', 'Dikirim'),
(2, 102, 'Kost Sekarpace', 'Diproses'),
(3, 103, 'Kost Jebres Tengah', 'Dikirim'),
(4, 104, 'Jl. Kolonel Sutarto No.12', 'Selesai'),
(5, 105, 'Asrama Mahasiswa UNS', 'Diproses'),
(6, 106, 'Kost Ngoresan', 'Diproses'),
(7, 107, 'Jl. Palur Raya No.5', 'Selesai'),
(8, 108, 'Kost belakang ISI', 'Dikirim'),
(9, 109, 'Jl. Slamet Riyadi No.450', 'Diproses'),
(10, 110, 'Perumahan UNS Jaten', 'Dikirim'),
(11, 111, 'Kost Gulon', 'Selesai'),
(12, 112, 'Jl. Ahmad Yani No.89', 'Diproses');
