--'Saya, Mirna Ainur Mustika Putri, dengan NIM L0225005,
--bersumpah demi Tuhan YME bahwa saya mengerjakan soal ujian ini berdasarkan
--hasil pencarian dan pemikiran saya sendiri dan tidak berkonsultasi pada teman lain
--melalui media apapun, ataupun mencari jawaban menggunakan bantuan AI. Saya siap
--menerima sanksi moral dan konsekuensi apapun apabila saya terbukti melanggar
--sumpah tersebut'



--  a. Tampilkan nama dan email dari pengguna yang belum melengkapi data nomor
--teleponnya.
SELECT u.name,u.email
FROM users u
WHERE u.phone_number IS NULL

-- b. Tampilkan nama produk dan harganya, khusus untuk produk yang memiliki harga di
--antara Rp 100.000 hingga Rp 500.000.
SELECT p.product_name, p.price
FROM products p
WHERE p.price BETWEEN '100000' AND '500000'

--c. tampilkan kode voucher yang nama kodenya mengandung kata "LENTERA".
SELECT v.voucher_code
FROM vouchers v
WHERE v.voucher_code LIKE '%LENTERA%'


--d. Tampilkan 2 id pesanan terbaru berdasarkan waktu pemesanan.
SELECT TOP 2 o.order_id, o.order_date
FROM orders o 
ORDER BY o.order_date 

--e. Hitung rata-rata harga produk dari seluruh barang yang terdaftar di dalam sistem.
SELECT AVG(x.price) AS 'rata-rata harga produk keseluruhan'
FROM products x


--f. Tampilkan order_id dari pesanan yang dilakukan secara normal tanpa menggunakan
--potongan voucher.
SELECT o.order_id, o.voucher_id
FROM orders o
WHERE o.voucher_id IS NULL

--g. Tampilkan metode pembayaran dan total akumulasi dana yang dibayarkan
--(amount_paid) untuk masing-masing metode pembayaran tersebut.
SELECT p.payment_method, SUM(p.amount_paid) AS 'total akumulasi dana'
FROM payments p
GROUP BY payment_method 

