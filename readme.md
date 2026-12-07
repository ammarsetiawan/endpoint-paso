# PASO Backend

REST API sederhana untuk mengelola data lomba terdaftar dan request lomba menggunakan Node.js, Express, dan MySQL.

## Teknologi

- Node.js
- Express
- MySQL
- `mysql2`

## Prasyarat

- [Node.js](https://nodejs.org/) versi yang mendukung package yang digunakan
- XAMPP atau MySQL/MariaDB

## Instalasi

1. Masuk ke folder proyek.
2. Jalankan MySQL dari XAMPP.
3. Buat database `paso` di phpMyAdmin.
4. Import file `paso.sql` ke database `paso`.
5. Install dependency dan jalankan server:

```bash
npm install
npm start
```

Backend tersedia di `http://localhost:3000`.

## Konfigurasi Database

Konfigurasi koneksi saat ini ada di `db.js`:

| Properti | Nilai |
| --- | --- |
| Host | `localhost` |
| User | `root` |
| Password | Kosong |
| Database | `paso` |
| Port | `3000` |

Sesuaikan nilai tersebut jika konfigurasi MySQL atau MariaDB berbeda.

## Struktur Data

### Tabel `lomba_terdaftar`

| Kolom | Deskripsi |
| --- | --- |
| `id` | ID lomba |
| `Nama_lomba` | Nama lomba |
| `Penyelenggara` | Penyelenggara lomba |
| `Kategori_lomba` | Kategori lomba |
| `waktu_lomba` | Waktu pelaksanaan |
| `Tempat` | Tempat atau media pelaksanaan |
| `link_info_lomba` | Tautan informasi lomba |

### Tabel `request_lomba`

| Kolom | Deskripsi |
| --- | --- |
| `id` | ID request |
| `link_info_lomba` | Tautan informasi lomba |
| `nama_requester` | Nama pemohon |
| `Nama_lomba` | Nama lomba |
| `Penyelenggara` | Penyelenggara lomba |
| `Kategori_lomba` | Kategori lomba |

## Endpoint API

| Method | URL | Keterangan |
| --- | --- | --- |
| `GET` | `/` | Menampilkan halaman utama |
| `GET` | `/daftar_lomba` | Menampilkan semua lomba terdaftar |
| `GET` | `/daftar_lomba/:id` | Menampilkan lomba berdasarkan ID |
| `GET` | `/request_lomba` | Menampilkan semua request lomba |
| `GET` | `/request_lomba/:id` | Menampilkan request lomba berdasarkan ID |
| `POST` | `/request_lomba` | Menambahkan request lomba |
| `PUT` | `/request_lomba/:id` | Mengubah request lomba |
| `DELETE` | `/request_lomba/:id` | Menghapus request lomba |

Format JSON:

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

- Pastikan MySQL dari XAMPP sudah aktif.
- Pastikan database bernama `paso` sudah dibuat.
- Import `paso.sql` ke database `paso`, bukan database lain.
- Pastikan kredensial dan port di `db.js` sesuai.
- Jika port `3000` sudah digunakan, hentikan proses lain yang memakai port tersebut atau ubah port pada `server.js`.
