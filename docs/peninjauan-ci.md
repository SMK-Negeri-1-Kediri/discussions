# Peninjauan berkala CI dan pengaturan repo

Dokumen pengelola repo diskusi. Ditulis 2 Januari 2027.

## CI Woodpecker

- Pipeline `.woodpecker.yaml` hanya berjalan pada event `push` dan
  `pull_request` (filter `when`), menjalankan `scripts/check-docs.sh`
  sebagai gerbang dan `scripts/check-links.sh` sebagai langkah
  `failure: ignore` untuk cek hidup tautan eksternal. GitHub Actions
  sengaja nonaktif; jangan membuat `.github/workflows/`.
- Image ter-pin digest (`alpine:3.25@sha256:...`, diperbarui dari tag
  `alpine:3.25` tanpa digest pada 2 Januari 2027). **Tinjau pin
  minimal tiap kuartal** atau saat ada CVE image: cek tag Alpine
  stabil terbaru, ambil digest manifest dari registry, ganti
  tag+digest sekaligus, jalankan `sh scripts/check-docs.sh` dan
  `sh scripts/check-links.sh`, lalu pastikan pipeline Woodpecker
  commit itu hijau.
- Webhook GitHub ke ci.dijoki.in menerima event yang lebih luas dari
  kebutuhan pipeline dokumen ini (termasuk deployment, release,
  pull_request_review). Mempersempitnya adalah pengaturan
  GitHub/Woodpecker yang bisa tertimpa aktivasi ulang repo di
  Woodpecker, jadi keputusan pengelola yang diverifikasi di
  pengaturan Woodpecker — jangan mengubah manual sepihak. Filter
  `when` sudah memastikan event ekstra tidak menjalankan langkah
  apa pun. Cron Woodpecker untuk cek tautan berkala juga pengaturan
  di sisi Woodpecker dan menunggu keputusan pengelola; sementara itu
  `check-links` berjalan (non-gerbang) tiap push/PR.

## Usulan pengaturan repo (keputusan pengelola, belum diterapkan)

- Kategori diskusi: ganti nama/deskripsi enam kategori bawaan Inggris
  ke Bahasa Indonesia (Pengumuman, Diskusi Umum, Ide, Jajak Pendapat,
  Tanya Jawab, Pamer Karya) atau pertahankan yang dibutuhkan saja,
  tambahkan pengingat privasi di deskripsi kategori, dan verifikasi
  siapa yang boleh membuat diskusi Announcements. Sesudah slug
  kategori berubah, nama berkas `.github/DISCUSSION_TEMPLATE/*.yml`
  dan panduan kategori di README wajib mengikuti.
- Moderasi: sahkan `docs/runbook-moderasi.md` (masih usulan),
  tetapkan moderator resmi, kontak keamanan khusus, tenggat tanggap,
  tangga sanksi, jalur banding, dan label triase.
- Aktifkan private vulnerability reporting dan secret scanning +
  push protection (terverifikasi masih nonaktif 2 Januari 2027).
- Proteksi branch `main`, peninjauan kolaborator/admin, dan nasib
  Wiki/Projects adalah keputusan pengelola tersendiri.
