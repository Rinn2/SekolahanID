
---

# Proyek SekolahID - Sistem Manajemen Pelatihan

<p align="left">
  <strong>SekolahID</strong> adalah sebuah platform digital berbasis web yang dirancang untuk mengelola dan menyelenggarakan program pelatihan secara efisien. Dibangun menggunakan framework Laravel, aplikasi ini menyediakan solusi lengkap mulai dari pendaftaran peserta, manajemen kursus, hingga proses pembayaran yang terintegrasi.
</p>

---

## ✨ Fitur Utama

* **Manajemen Pengguna**: Sistem autentikasi lengkap untuk pendaftaran dan login peserta.
* **Katalog Kursus**: Tampilan daftar program pelatihan yang tersedia.
* **Pendaftaran Online**: Alur pendaftaran yang mudah bagi calon peserta.
* **Integrasi Pembayaran**: Sistem pembayaran aman menggunakan **Midtrans**.
* **Notifikasi Email**: Pengiriman notifikasi otomatis melalui email untuk aktivasi akun dan reset password.

---

## ⚙️ Prasyarat Teknologi

Pastikan lingkungan pengembangan Anda memenuhi persyaratan berikut:

* **PHP >= 8.1**
* **Composer** (Manajer dependensi untuk PHP)
* **Node.js & NPM** (Untuk manajemen aset frontend)
* **Database Server** (Contoh: MySQL, MariaDB, atau PostgreSQL)

---

## 🚀 Panduan Instalasi

### 1. Clone Repositori

```bash
git clone https://github.com/Rinn2/SekolahanID.git
cd sekolahid-project
```

### 2. Instal Dependensi Backend (Laravel)

```bash
composer install
```

### 3. Instal Dependensi Frontend

```bash
npm install
```

### 4. Salin dan Konfigurasi File `.env`

Salin file `.env.example` menjadi `.env` lalu sesuaikan isinya:

```bash
cp .env.example .env
```

Contoh konfigurasi penting:

```env
APP_NAME="SekolahanID - Sistem Pelatihan"
APP_ENV=local
APP_KEY=base64:PHPJnyAMIpsCMmET9FIziN9e+GsBtLe8XPrFaXqLu3w=
APP_DEBUG=true
APP_URL=http://localhost

# Database
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=your_db
DB_USERNAME=root
DB_PASSWORD=

# Midtrans Configuration (ubah sesuai akun masing-masing)
MIDTRANS_SERVER_KEY=YOUR_SERVER_KEY
MIDTRANS_CLIENT_KEY=YOUR_CLIENT_KEY
MIDTRANS_IS_PRODUCTION=false
MIDTRANS_MERCHANT_ID=YOUR_MERCHANT_ID
MIDTRANS_NOTIFICATION_URL=http://127.0.0.1:8000/payment/notification
MIDTRANS_FINISH_URL=http://127.0.0.1:8000/payment/finish
MIDTRANS_UNFINISH_URL=http://127.0.0.1:8000/payment/unfinish
MIDTRANS_ERROR_URL=http://127.0.0.1:8000/payment/error

# Mail Configuration (contoh dengan Gmail)
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=youremail@gmail.com
MAIL_PASSWORD=your_app_password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS="youremail@gmail.com"
MAIL_FROM_NAME="${APP_NAME}"
```

> ⚠️ **Catatan:**
>
> * Ganti `MIDTRANS_SERVER_KEY`, `MIDTRANS_CLIENT_KEY`, `MIDTRANS_MERCHANT_ID`, dan akun email sesuai milik Anda.
> * Untuk Gmail, gunakan **App Password** agar lebih aman.

### 5. Generate Key Aplikasi

```bash
php artisan key:generate
```

### 6. Migrasi Database

```bash
php artisan migrate --seed
```

### 7. Menjalankan Server

Jalankan backend Laravel:

```bash
php artisan serve
```

Jalankan frontend (Vite):

```bash
npm run dev
```

Aplikasi dapat diakses di:
👉 `http://127.0.0.1:8000`

---

## 📦 Struktur Utama Proyek

* `app/` → kode backend Laravel
* `resources/views/` → template Blade
* `public/` → file publik (assets, gambar, JS, CSS)
* `routes/web.php` → definisi routing aplikasi

---

## 💳 Integrasi Midtrans

1. Daftar akun di [Midtrans Dashboard](https://dashboard.midtrans.com/).
2. Ambil **Server Key** dan **Client Key** dari menu `Settings > Access Keys`.
3. Masukkan ke file `.env`.
4. Pastikan `MIDTRANS_NOTIFICATION_URL` sesuai dengan URL server lokal/hosting.

---

## 📧 Konfigurasi Email

* Jika menggunakan Gmail: aktifkan **2FA** lalu buat **App Password** untuk SMTP.
* Masukkan `MAIL_USERNAME` dan `MAIL_PASSWORD` sesuai.
* Gunakan Mailtrap.io jika hanya untuk testing lokal.

---

## 📝 Lisensi

Proyek ini dikembangkan untuk kebutuhan akademik dan pembelajaran.

---

