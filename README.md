# KampusKu

Tugas II Pemrograman Mobile II, Semester Ganjil 2026/2027.

## Identitas

- Nama: Nabil Bulqini Rosanda
- NIM: 24552011332
- Kelas: TIF RP 24 CID A
- Program studi: Teknik Informatika, Universitas Teknologi Bandung
- Dosen pengampu: Sutani, S.T., M.T.

## Praktikum

Alur tiga halaman: Beranda (`/`), Detail Mata Kuliah (`/detail`), dan Form Tugas (`/form`). Semua rute dibuat lewat `AppRoutes.generate` (`onGenerateRoute`). Rute yang tidak dikenal, misalnya `/salah`, menampilkan halaman error.

Form Tugas mengembalikan data ke halaman detail dengan `Navigator.pop`, dan halaman detail menerimanya dengan `await Navigator.pushNamed<Tugas>`. Form Tugas memakai `PopScope` untuk menampilkan dialog konfirmasi saat form sudah diisi.

## Cara Menjalankan

```bash
flutter pub get
flutter run -d chrome
```

