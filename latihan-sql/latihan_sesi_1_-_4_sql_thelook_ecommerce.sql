-- sesi 1 Persiapan Sebelm Kelas

select id, gender, country -- memilih kolom
from `bigquery-public-data.thelook_ecommerce.users` -- memilih tabel
limit 10; -- memberikan limit jumlah baris yang tampil

-- sesi 2 latihan mandiri

-- tugas 1 tampilkan 10 data order terbaru berdasarkan tanggal pemesanan

SELECT * 
from `bigquery-public-data.thelook_ecommerce.orders` 
order by created_at desc
limit 10;

-- tugas 2 tampilkan order dengan status complete dan jumlah item lebih dari 1

SELECT *
from `bigquery-public-data.thelook_ecommerce.orders` 
where status = 'Complete' and num_of_item > 1;

-- tugas 3 tampilkan daftar status order yang unik tanpa duplikasi

SELECT distinct status
from `bigquery-public-data.thelook_ecommerce.orders` 
group by status;

-- tugas 4

select order_id, num_of_item
from `bigquery-public-data.thelook_ecommerce.orders`
order by num_of_item desc
limit 10;

-- sesi 3 latihan mandiri

-- soal 1 berapa total jumlah order

SELECT COUNT(*) as total_order
FROM `bigquery-public-data.thelook_ecommerce.orders`;

-- soal 2 berapa total item yang terjual

select sum(num_of_item) as total_item_terjual
from `bigquery-public-data.thelook_ecommerce.orders`;

-- soal 3 berapa rata rata jumlah item disetiap order

select avg(num_of_item) as rata_rata_item
from `bigquery-public-data.thelook_ecommerce.orders`;

-- soal 4 berapa jumlah item terendah dan tertinggi di satu order

select min(num_of_item) as minimum_item, max(num_of_item) as maksimum_item
from `bigquery-public-data.thelook_ecommerce.orders`;

-- soal 5 berapa jumlah order dan total item untuk setiap status order?
select status, count(*) as jumlah_order, sum(num_of_item) as total_item
from `bigquery-public-data.thelook_ecommerce.orders`
group by status;


-- sesi 4 latihan mandiri

-- soal 1 tampilkan seluruh order dengan status complete atau shipped

SELECT *
from `bigquery-public-data.thelook_ecommerce.orders` 
where status in ("Complete", "Shipped")
limit 10;

-- soal 2 tampilkan order yang dibuat pada periode 1 - 31 januari 2026

SELECT * 
from `bigquery-public-data.thelook_ecommerce.orders` 
where created_at BETWEEN "2026-01-01" and "2026-01-31";

-- soal 3 tampilkan ringkasan jumlah order perstatus
-- hanya status dengan jumlah order lebih dari 1000

select status, count(*) as total_order
from `bigquery-public-data.thelook_ecommerce.orders`
group by status
having count(*) > 1000
order by total_order desc;


-- soal 4 tampilkan order yang belum dikirim (shipped_at) masih null

SELECT *
from `bigquery-public-data.thelook_ecommerce.orders` 
where shipped_at is null;

-- soal 5 tampilkan order dengan total item (num_of_item) lebih dari 3 dan status bukan cancelled

select*
from `bigquery-public-data.thelook_ecommerce.orders`
where status like "Comp%";













