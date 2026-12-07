-- soal 1. Analisis Produk
-- Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk,
-- kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20
-- produk pertama.

select name, category, department, brand, retail_price
from `bigquery-public-data.thelook_ecommerce.products`
limit 20;

-- soal 2. Identifikasi Produk Premium
--Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan
--retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu
--urutkan dari harga tertinggi ke terendah.

select name, category, brand, retail_price
from `bigquery-public-data.thelook_ecommerce.products`
where retail_price > 100
order by retail_price desc;

-- soal 3. Evaluasi Kategori Produk
-- Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah
-- produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk
-- terbesar.

select category, 
count(*) as total_product, 
from `bigquery-public-data.thelook_ecommerce.products`
group by category
order by total_product desc;

-- insight

-- 1.terdapat stok yang banyak dari produk dengan kategori intimates, jeans, tops & tees dan lain lain yang jumlahnya diatas 1000, perlunya diprioritaskan untuk promosi agar lebih cepat laku sehingga tidak menimbun stok barang digudang.

-- 2. terdapat kategori duplikat dan mirip seperti socks, socks & hosiery, suits, suits & sport coats, dari temuan ini diharapkan agar mengevaluasi pengelompokan kategori agar pelanggan lebih mudah mencari items.

-- 3. adanya produk kategori yang jumlah produknya sudah sangat sedikit seperti clothing sets yang perlu di restok



-- soal 4. Mengenal Pelanggan dan Pesanan
-- Tim CRM ingin melihat pelanggan yang melakukan pemesanan. Gabungkan tabel users dan
-- orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama
-- depan dan nama belakang pelanggan. 

select
o.order_id, o.status, o.created_at, 
u.id, u.first_name, u.last_name
from
`bigquery-public-data.thelook_ecommerce.orders` as o
inner join `bigquery-public-data.thelook_ecommerce.users` as u
on o.order_id = u.id;



-- 5. Analisis Penjualan per Kategori
-- Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan
-- tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori.
-- Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan
-- order_items.sale_price sebagai nilai transaksi per item.

select
p.category,
round(sum(oi.sale_price), 2) as total_penjualan, 
from
`bigquery-public-data.thelook_ecommerce.order_items` as oi
join `bigquery-public-data.thelook_ecommerce.products` as p
on oi.id = p.id
group by p.category
order by total_penjualan desc;


-- insight
-- 1. terdapat 8 peringkat kategori yang penjualannya diatas 1 juta, tim marketing perlu memprioritaskan kategori ini sebagai bahan promosi.

-- 2. pada kategori yang terdapat duplikat seperti suits dan suits & sports coats dan juga socks dan socks & hosiery hasil penjualannya tidak mencerminkan yang sebenarnya karena terpisah dalam 2 kategori yang berbeda, seharusnya total penjualan kategori duplikat ini bisa digabungkan untuk melihat total penjualan yang sebenarnya.

