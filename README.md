# TUGAS RUTIN 5
## Halaman Menu UMKM Kuliner Medan

### A. Identitas Mahasiswa

Nama            : Khairida Octavia Ramadhani
NIM             : 4241250002
Program studi   : Ilmu Komputer
Mata kuliah     : Pemograman Mobile
Pertemuan       : 4
Tugas           : TR 4
Dosen pengampu  : Adidtya Perdana, S.T., M.Kom.

---

### B. Deskripsi Aplikasi

Dapur Mamak Medan merupakan aplikasi katalog digital sederhana untuk UMKM kuliner yang menyajikan informasi usaha dan berbagai pilihan makanan khas Medan. Aplikasi ini dikembangkan menggunakan Flutter dan Material Design 3.

Informasi yang ditampilkan meliputi identitas usaha, deskripsi, alamat, nomor telepon, email, serta empat pilihan menu beserta harga dan kategorinya. Pengguna juga dapat menandai menu sebagai favorit melalui ikon hati. Aplikasi menyediakan mode terang dan gelap serta beberapa tombol interaktif untuk memberikan informasi kepada pengguna.

### C. Screenshot Aplikasi

**1. Tampilan Mode Terang**

![Tampilan aplikasi mode terang](screenshots/mode_terang.png)

**2. Tampilan Mode Gelap**

![Tampilan aplikasi mode gelap](screenshots/mode_gelap.png)

---

### D. Diagram Widget Tree

Diagram berikut menggambarkan susunan widget pada aplikasi Dapur Mamak Medan. Penanda digunakan untuk membedakan widget yang bersifat Stateless dan Stateful.

```mermaid
flowchart TD
    A["DapurMamakApp<br/>STATEFUL"]
    B["MaterialApp"]
    C["HalamanMenu<br/>STATELESS"]
    D["Scaffold"]
    E["AppBar"]
    F["IconButton Tema"]
    G["SingleChildScrollView"]
    H["Column"]
    I["Identitas UMKM"]
    J["Informasi Usaha"]
    K["Card + ListTile"]
    L["Daftar Menu"]
    M["KartuMenu<br/>STATELESS × 4"]
    N["TombolFavorit<br/>STATEFUL × 4"]
    O["Tombol Material 3"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    D --> G
    G --> H
    H --> I
    H --> J
    J --> K
    H --> L
    L --> M
    M --> N
    H --> O
```

**Keterangan:**
- **STATEFUL:** DapurMamakApp dan TombolFavorit.
- **STATELESS:** HalamanMenu dan KartuMenu.
- DapurMamakApp mengelola perubahan tema aplikasi.
- TombolFavorit mengelola perubahan status favorit setiap menu.

### E. Penjelasan Arsitektur Flutter dan Pemilihan Widget

Widget tree merupakan susunan widget yang membentuk antarmuka aplikasi. Pada Dapur Mamak Medan, susunan dimulai dari DapurMamakApp, MaterialApp, HalamanMenu, Scaffold, hingga berbagai komponen seperti AppBar, Card, ListTile, dan KartuMenu. Susunan tersebut mempermudah pengembangan karena setiap bagian memiliki fungsi tersendiri.

Element tree berperan menghubungkan widget dengan posisinya dalam antarmuka. Struktur ini mempertahankan elemen dan state ketika aplikasi mengalami pembangunan ulang. Contohnya terlihat pada DapurMamakApp dan TombolFavorit, yang mempertahankan data perubahan tema maupun status favorit ketika setState() dipanggil.

Render tree bertugas mengatur ukuran, posisi, tata letak, dan proses penggambaran widget ke layar. Pada aplikasi ini, proses tersebut digunakan untuk menampilkan gambar, kartu menu, teks, serta komponen lainnya sesuai susunan yang telah dibuat.

Pemilihan StatelessWidget diterapkan pada HalamanMenu dan KartuMenu karena keduanya menampilkan data yang tidak berubah secara langsung akibat interaksi pengguna. Sebaliknya, StatefulWidget digunakan pada DapurMamakApp untuk mengatur mode terang dan gelap, serta TombolFavorit untuk mengubah ikon hati. Pemisahan ini membuat pengelolaan tampilan dan data lebih terstruktur.

### F. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami instruksi praktikum dan membantu pemeriksaan kesalahan program Seluruh kode diuji melalui Visual Studio Code dengan menjalankan aplikasi dan pengujian widget menggunakan Flutter.

---

**Tugas Rutin 5 – Pemrograman Mobile**  
**Universitas Negeri Medan**