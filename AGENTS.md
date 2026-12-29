# AGENTS.md — discussions (SMK Negeri 1 Kediri)

## Tujuan repo

Ruang diskusi komunitas GitHub organisasi SMK Negeri 1 Kediri. Isi repo
hanya dokumen pendukung (README, panduan, template) dan konfigurasi CI;
diskusinya sendiri ada di tab Discussions. Tidak ada kode aplikasi,
dependensi, atau perintah build/test aplikasi di repo ini.

## Struktur

- `README.md` — tujuan, status, cara berdiskusi, aturan dasar, lisensi.
- `CODE_OF_CONDUCT.md` — aturan perilaku dan privasi peserta diskusi.
- `CONTRIBUTING.md` — cara mengusulkan perubahan dokumen.
- `.github/ISSUE_TEMPLATE/` — template bug, fitur, dan audit; semuanya
  mewajibkan bukti dan memperingatkan soal data pribadi.
- `.woodpecker.yaml` — CI Woodpecker (ci.dijoki.in): memeriksa dokumen
  wajib ada dan tidak kosong. GitHub Actions sengaja nonaktif; jangan
  membuat `.github/workflows/`.

## Aturan kerja

- Jangan mengarang status, pengelola, jadwal, atau kanal resmi. Fakta
  yang belum terbukti ditulis sebagai belum terverifikasi / menunggu
  keputusan pengelola organisasi.
- Repo ini publik: jangan pernah commit secret, token, atau data pribadi
  siswa/guru. Temuan secret cukup disebut file/baris dan jenisnya.
- Lisensi berkas repo MIT (lihat `LICENSE`); tulisan peserta diskusi
  tetap milik penulisnya. Jangan mengganti lisensi tanpa keputusan
  pemilik organisasi.
- Perubahan dokumen lewat commit/PR kecil yang jelas; sebutkan file yang
  diubah dan bukti pemeriksaannya (hasil CI Woodpecker).
- Keputusan produk/komunitas (kategori diskusi, moderator, arsip repo,
  branch protection) adalah keputusan pengelola organisasi: tulis sebagai
  issue saran, jangan diterapkan sepihak.
