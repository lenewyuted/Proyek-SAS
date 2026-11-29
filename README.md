##TechHub — E-Commerce Platform for PC Components

**TechHub** adalah aplikasi web e-commerce berbasis PHP Native yang dirancang khusus untuk penjualan komponen perangkat keras komputer (PC Components) bergaransi dan original. Aplikasi ini menyediakan pengalaman belanja lengkap bagi PC builders, gamers, dan creators, mulai dari pencarian katalog, perbandingan spesifikasi produk, rekomendasi rakitan, hingga manajemen inventaris, pesanan, dan transaksi di sisi administrator.

## Fitur Utama

Customer (Pembeli)

*Katalog & Pencarian Produk*: Filter berdasarkan kategori (Processors, Motherboards, Graphics Cards, RAM & Storage, Power Supplies), produk unggulan (Featured Products), serta pencarian kata kunci.

*Detail & Ulasan Produk*: Informasi spesifikasi lengkap, rating bintang rata-rata, dan kolom ulasan terverifikasi khusus bagi pembeli yang telah menyelesaikan transaksi.

*Compare & Recommendation*: Fitur perbandingan spesifikasi antar komponen serta halaman rekomendasi produk.

*Hybrid Shopping Cart*: Keranjang belanja berbasis session untuk pengunjung (guest) yang otomatis tersinkronisasi dan digabungkan (merge & restore) ke database saat pengguna melakukan login.

*Multi-Method Checkout*: Mendukung metode pengiriman (Regular* & Express) serta pembayaran melalui Credit/Debit Card, Bank Transfer (Virtual Account) beserta unggah bukti pembayaran, dan E-Wallet.

*Manajemen Akun & Riwayat Pesanan*: Pembaruan profil alamat pengiriman dan pemantauan riwayat transaksi (Order History).

### Administrator

*Admin Dashboard*: Ringkasan statistik penjualan, kalender interaktif, dan pintasan manajemen toko.

*Manajemen Produk & Kategori (CRUD)*: Tambah, ubah, dan hapus data produk beserta unggah gambar komponen serta pengelolaan kategori.

*Manajemen Order Data*: Pemantauan seluruh pesanan masuk, pengecekan detail item dan bukti pembayaran, serta pembaruan status pengiriman/pesanan pelanggan.

*Manajemen Pengguna & Profil Admin*: Pemantauan daftar akun pengguna terdaftar serta pengelolaan profil administrator.

## Teknologi yang Digunakan

*Backend*: PHP 8.x (Native PHP dengan pola pemisahan Actions, Repositories, Validations, dan Middleware)

*Database*: MySQL (menggunakan koneksi PDO dengan Prepared Statements untuk mencegah SQL Injection)

*Frontend*: HTML5, CSS3 (Custom Modular CSS dengan tema Absolute Blue dan tipografi Inter / Kumbh Sans), JavaScript (Vanilla JS & Fetch API)

*UI Library & Icons*: Bootstrap 4.6, Font Awesome 6

## Arsitektur Proyek

Aplikasi dibangun dengan pendekatan modular tanpa framework untuk memisahkan logika bisnis, akses data, validasi, dan tampilan antarmuka:

Proyek-SAS/
├── actions/                    # Endpoint pemrosesan form & request (POST/AJAX)
│   ├── auth/                   # Login, register, dan logout
│   ├── cart/                   # Tambah, ubah kuantitas (check-qty), dan hapus item keranjang
│   ├── categories/             # CRUD kategori produk
│   ├── checkout/               # Validasi & pemrosesan pesanan (process.php)
│   ├── orders/                 # Pembaruan status & pengelolaan data pesanan
│   ├── products/               # CRUD data produk & spesifikasi
│   ├── profile-admin/          # Pembaruan profil administrator
│   ├── profile-user/           # Pembaruan profil pelanggan
│   ├── recommendation/         # Pemrosesan filter rekomendasi komponen
│   ├── reviews/                # Simpan dan hapus ulasan produk
│   └── users/                  # Pengelolaan data pengguna oleh admin
├── assets/                     # Aset statis
│   ├── icon/                   # Ikon kategori & antarmuka
│   └── img/                    # Logo, gambar produk, dan bukti pembayaran (payments/)
├── components/                 # Komponen UI yang dapat digunakan ulang (reusable)
│   ├── admin/                  # Sidebar & navbar panel admin
│   └── landing/                # Header dan footer utama pelanggan
├── config/                     # Konfigurasi koneksi database (database.php) & konstanta
├── middleware/                 # Pengecekan sesi dan hak akses role (auth.php)
├── pages/                      # Halaman antarmuka pengguna (Views)
│   ├── admin/                  # Dashboard, categories, order-data, products, profile, users
│   ├── auth/                   # Halaman login dan register
│   ├── compare/                # Halaman perbandingan produk
│   ├── contact/                # Halaman informasi & dukungan
│   ├── errors/                 # Halaman penanganan error (403/404)
│   ├── landing-page/           # Halaman utama (Hero, Categories, Featured, Promo)
│   ├── products/               # Halaman detail & deskripsi produk
│   ├── recommendation/         # Halaman rekomendasi komponen
│   └── user/                   # Cart, order history, checkout, dan profil user
├── repositories/               # Query database terpusat (PDO)
│   ├── cart-repository.php
│   ├── category-repository.php
│   ├── order-repository.php
│   ├── product-repository.php
│   ├── review-repository.php
│   ├── specification-repository.php
│   └── user-repository.php
├── styles/                     # Stylesheet modular per halaman dan komponen
│   ├── admin/
│   ├── auth/
│   ├── components/
│   ├── pages/
│   ├── base.css
│   └── index.css
├── validations/                # Validasi input server-side
│   ├── auth-validation.php
│   ├── category-validation.php
│   ├── order-data-validation.php
│   ├── product-validation.php
│   ├── profile-validation.php
│   ├── review-validation.php
│   └── user-validation.php
└── index.php                   # Entry point utama aplikasi


## Panduan Instalasi

### Prasyarat

*PHP* versi 8.0 atau lebih baru (dengan ekstensi `pdo_mysql` aktif)

*MySQL*

* Web server lokal seperti *Laragon*

### Langkah-Langkah Instalasi

1. *Clone atau Ekstrak Repositori*
   Simpan folder proyek ke direktori web server Anda (misalnya `C:\laragon\www\Proyek-SAS` atau `C:\xampp\htdocs\Proyek-SAS`):

   ```bash
   git clone https://github.com/username/techhub.git
   cd Proyek-SAS
   ```

2. *Buat dan Impor Database*

   * Buka *phpMyAdmin* atau klien MySQL Anda.

   * Buat database baru (misalnya `techhub_db`).

   * Impor file skema SQL proyek ke dalam database tersebut (mencakup tabel `users`, `categories`, `products`, `specifications`, `carts`, `orders`, `order_items`, `payments`, dan `reviews`).

3. *Konfigurasi Koneksi Database*
   Sesuaikan kredensial database pada file `config/database.php`:

   ```php
   $host     = 'localhost';
   $dbname   = 'Proyek-SAS';
   $username = 'root';
   $password = '';
   ```

4. *Siapkan Direktori Unggahan*
   Pastikan folder penyimpanan gambar produk dan bukti pembayaran tersedia dan memiliki izin tulis (*write permission*):

   * `assets/img/`

   * `assets/img/payments/`

5. *Jalankan Aplikasi*
   Karena aplikasi menggunakan *root-relative URL routing* (`/`), jalankan server langsung dari root folder proyek menggunakan PHP Built-in Server atau Virtual Host:

   ```bash
   php -S localhost:3000
   ```

   Buka browser dan akses `http://localhost:3000`.

## Panduan Penggunaan

1. *Menjelajahi Produk*: Pengunjung dapat melihat produk unggulan, memfilter berdasarkan kategori, atau menggunakan kolom pencarian di header.

2. *Menambahkan ke Keranjang*: Buka detail produk, tentukan jumlah melalui tombol `-` / `+` (otomatis tervalidasi terhadap stok database), lalu klik *Add to Cart*.

3. *Autentikasi & Sinkronisasi*: Jika pengunjung belum masuk, klik *Login* atau *Register*. Isi keranjang sebelum login akan otomatis digabungkan ke akun pengguna.

4. *Proses Checkout*:

   * Masuk ke halaman **Shopping Cart** dan lanjutkan ke **Checkout**.

   * Lengkapi alamat pengiriman (Shipping Address), pilih layanan pengiriman (Regular / Express), dan pilih metode pembayaran (Credit Card, Bank Transfer, atau E-Wallet).

   * Klik **Bayar Sekarang** untuk menyelesaikan transaksi dan melihat ringkasan pesanan pada halaman sukses.

5. *Akses Administrator*: Masuk menggunakan akun dengan `role = 'admin'` untuk mengakses dashboard pengelolaan produk, kategori, data pesanan (Order Data), dan pengguna.

## Kontribusi

Kontribusi untuk pengembangan fitur maupun perbaikan bug sangat terbuka:

1. *Fork* repositori ini.

2. Buat *branch* fitur baru (`git checkout -b fitur/nama-fitur`).

3. Lakukan perubahan dan *commit* (`git commit -m "Menambahkan fitur baru"`).

4. *Push* ke *branch* Anda (`git push origin fitur/nama-fitur`).

5. Ajukan **Pull Request** dengan deskripsi perubahan yang jelas.

## Lisensi

Proyek ini didistribusikan di bawah lisensi *MIT License*. Anda bebas menggunakan, memodifikasi, dan mendistribusikan kode ini untuk keperluan pembelajaran maupun pengembangan lebih lanjut.