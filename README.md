# Mini Project SQL: Analisis Data TheLook E-commerce

**Nama:** Riki  
**Tools:** Google BigQuery  
**Dataset:** `bigquery-public-data.thelook_ecommerce`  

---

## 📌 Deskripsi Project
Project ini bertujuan untuk melakukan analisis data dasar menggunakan SQL pada dataset publik **TheLook E-commerce** di Google BigQuery. Analisis dilakukan untuk membantu tim bisnis (Product, Marketing, CRM, dan Manajemen) memahami karakteristik produk, perilaku pelanggan, serta kategori produk yang berkontribusi paling besar terhadap penjualan.

---

## 📊 Dataset & Tabel yang Digunakan
Dataset yang digunakan berasal dari `bigquery-public-data.thelook_ecommerce` dengan tabel-tabel berikut:
- `products`: Informasi detail mengenai produk, kategori, merek, dan harga retail.
- `users`: Informasi mengenai pelanggan/pengguna.
- `orders`: Informasi status dan tanggal pemesanan.
- `order_items`: Informasi transaksi per item, termasuk harga penjualan aktual (`sale_price`) dan status item.

---

## ❓ Pertanyaan Bisnis & Query SQL

### 1. Evaluasi Kategori Produk (Soal 3)
**Tujuan:** Mengetahui kategori produk dengan jumlah produk terbanyak di platform.

```sql
SELECT 
  category, 
  COUNT(id) AS jumlah_produk
FROM 
  `bigquery-public-data.thelook_ecommerce.products`
GROUP BY 
  category
ORDER BY 
  jumlah_produk DESC;

````

-----

### 2\. Analisis Penjualan per Kategori (Soal 5)

**Tujuan:** Mengetahui kategori produk yang menghasilkan total nilai penjualan (*revenue*) terbesar, dengan mengecualikan pesanan yang dibatalkan (`Cancelled`) atau dikembalikan (`Returned`).

``` sql
SELECT 
  p.category,
  SUM(oi.sale_price) AS revenue
FROM 
  `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN 
  `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
WHERE 
  oi.status NOT IN ('Returned', 'Cancelled')
GROUP BY 
  p.category
ORDER BY 
  revenue DESC;

```

-----

## 💡 Insight & Temuan Bisnis

1.  **Jumlah Produk per Kategori:**
    
      - Kategori dengan variasi produk terbanyak adalah **Intimates** (2.363 produk).
      - Kategori dengan variasi produk paling sedikit adalah **Clothing Sets** (37 produk).

2.  **Performa Penjualan (*Revenue*) per Kategori:**
    
      - Kategori yang menyumbangkan pendapatan tertinggi adalah **Outerwear & Coats** dengan total penjualan sebesar **$1,015,189.40**.
      - Kategori dengan pendapatan terendah adalah **Clothing Sets** sebesar **$12,689.98**.

-----

## 📁 Struktur Repositori

  - `project_01.sql` : Berisi seluruh query SQL untuk menjawab pertanyaan bisnis.
  - `README.md` : Dokumentasi project, metodologi, dan temuan utama.
