# Tugas Praktikum - Pertemuan 05 [Halaman Profile Mahasiswa]

**Identitas Mahasiswa:**
* **Nama:** Zahra Tsabitah
* **NPM:** 4523210145
* **Mata Kuliah:** Prak. Pemrograman Berbasis Mobile (B)

---

## Deskripsi Tugas
Tugas ini mengimplementasikan pengelolaan **State** dalam Flutter menggunakan **StatefulWidget**. Aplikasi terdiri dari dua halaman utama:
1.  **Halaman Profil:** Menampilkan identitas mahasiswa secara lengkap (7 data).
2.  **Halaman Edit Profil:** Form untuk mengubah data profil yang kemudian hasilnya dikirim kembali ke halaman utama menggunakan `Navigator.pop`.

---

## Tampilan Bukti Aplikasi

Berikut adalah dokumentasi hasil implementasi navigasi dan perubahan *state* pada aplikasi profil mahasiswa:

| Halaman Profil (Awal) | Halaman Edit Profil | Hasil Setelah Update |
| :---: | :---: | :---: |
| ![alt text](image-6.png)| ![alt text](image-4.png) | ![alt text](image-5.png)|

---

## Implementasi Fitur Utama
* **StatefulWidget:** Digunakan pada `ProfilePage` untuk menyimpan dan memperbarui data profil secara dinamis.
* **Navigator Push & Pop:** Mengelola perpindahan antar layar dan pengiriman data balik (*callback*) dari halaman Edit ke halaman Profil.
* **TextEditingController:** Digunakan untuk menangkap inputan user pada form edit.
---
*Dokumentasi bukti keberhasilan implementasi pengelolaan state dan navigasi halaman.*