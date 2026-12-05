# PASO Backend

Panduan untuk menjalankan backend PASO secara lokal menggunakan Node.js dan MySQL dari XAMPP.

## Prasyarat

- [Node.js](https://nodejs.org/) terpasang.
- XAMPP terpasang.

## 1. Jalankan MySQL dari XAMPP

1. Buka **XAMPP Control Panel**.
2. Klik **Start** pada **MySQL**. Jalankan **Apache** juga jika ingin membuka phpMyAdmin melalui browser.
3. Buka [http://localhost/phpmyadmin](http://localhost/phpmyadmin).

## 2. Buat database dan import `paso.sql`

1. Di phpMyAdmin, pilih **New** lalu buat database bernama `paso` dengan collation `utf8mb4_general_ci`.
2. Pilih database `paso` yang baru dibuat.
3. Buka tab **Import**.
4. Klik **Choose File** dan pilih file `paso.sql` di folder project ini.
5. Biarkan format **SQL**, lalu klik **Import** atau **Go** di bagian bawah.
6. Pastikan tabel `lomba_terdaftar` dan `request_lomba` muncul di database `paso`.

File SQL tersebut juga mengisi beberapa data awal.

## 3. Install dependency

Buka terminal di folder project, yaitu folder yang berisi `package.json`, lalu jalankan:

```bash
npm install
```

## 4. Jalankan backend

```bash
npm start
```

Backend berjalan di [http://localhost:3000](http://localhost:3000). Biarkan terminal tetap terbuka selama backend digunakan.

Konfigurasi MySQL saat ini ada di `db.js`:

- Host: `localhost`
- User: `root`
- Password: kosong
- Database: `paso`
- Port MySQL default: `3306`

Jika kredensial atau port MySQL XAMPP berbeda, sesuaikan konfigurasi tersebut sebelum menjalankan backend.

## Endpoint

| Method | URL | Keterangan |
| --- | --- | --- |
| `GET` | `/` | Cek halaman utama backend |
| `GET` | `/daftar_lomba` | Melihat daftar lomba |
| `GET` | `/request_lomba` | Melihat request lomba |
| `POST` | `/request_lomba` | Menambahkan request lomba |
| `PUT` | `/request_lomba/:id` | Mengubah data request lomba |
| `DELETE` | `/request_lomba/:id` | Menghapus request lomba |

Untuk request `POST`, gunakan `Content-Type: application/json` dan kirim semua field wajib, tanpa koma setelah field terakhir:

```json
{
  "link_info_lomba": "https://ipb.ac.id",
  "nama_requester": "Nama Pemohon",
  "Nama_lomba": "Lomba Karya Tulis",
  "Penyelenggara": "IPB",
  "Kategori_lomba": "Karya Tulis"
}
```

## Troubleshooting

- **Database connection error**: pastikan MySQL di XAMPP aktif dan konfigurasi di `db.js` sesuai.
- **Database `paso` tidak ditemukan**: buat database `paso` terlebih dahulu sebelum import.
- **Tabel tidak ditemukan**: import `paso.sql` ke database `paso`, bukan ke database lain.
- **Port 3000 sudah digunakan**: hentikan proses lain yang memakai port tersebut sebelum menjalankan backend.
