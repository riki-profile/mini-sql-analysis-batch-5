-- Analisis Sederhana Dataset The Look E-commerce
-- Nama   : Riki
-- Tools  : Google BigQuery

-- 3. Evaluasi Kategori Produk
-- Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah
-- produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk
-- terbesar.

SELECT
  category,
  COUNT(id) AS jumlah_produk
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY 
  category
ORDER BY jumlah_produk DESC;

-- Temuan
-- 1. Kategori dengan produk terbanyak dipegang oleh 'Intimates' sebanyak 2.363 produk
-- 2. Sedangkan kategori dengan produk paling sedikit adalah 'Clothing Sets' sebanyak 37 produk


-- 5. Analisis Penjualan per Kategori
-- Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. Gabungkan
-- tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori.
-- Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar. Gunakan
-- order_items.sale_price sebagai nilai transaksi per item.
SELECT
  p.category,                   --non agg
  SUM(oi.sale_price) AS revenue --agg
FROM bigquery-public-data.thelook_ecommerce.order_items AS oi
JOIN bigquery-public-data.thelook_ecommerce.products AS p
  ON oi.product_id = p.id
WHERE
  oi.status NOT IN ('Returned', 'Cancelled')
GROUP BY
  p.category
ORDER BY
  revenue DESC;

-- Temuan
-- 1. Revenue tertinggi dimiliki oleh kategori 'Outerwear & Coats'(1,015,189.40)
-- 2. Sedangkan kategori produk dengan pendapatan terendah adalah 'Clothing Sets'(12,689.98)













