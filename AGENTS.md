# AGENTS.md — discussions (SMK Negeri 1 Kediri)

## Tujuan repo

Ruang diskusi komunitas GitHub organisasi SMK Negeri 1 Kediri. Isi repo
hanya dokumen pendukung (README, panduan, template) dan konfigurasi CI;
diskusinya sendiri ada di tab Discussions. Tidak ada kode aplikasi,
dependensi, atau perintah build/test aplikasi di repo ini.

## Struktur

- `README.md` — tujuan, status, cara berdiskusi, aturan dasar, lisensi.
- `CODE_OF_CONDUCT.md` — aturan perilaku, safeguarding, dan privasi peserta.
- `SECURITY.md` — cakupan keamanan, jalur laporan, prosedur data terlanjur bocor.
- `SUPPORT.md` — kanal pertanyaan, issue, dan laporan sensitif.
- `CONTRIBUTING.md` — cara mengusulkan perubahan dokumen.
- `.github/ISSUE_TEMPLATE/` — template bug, fitur, dan audit + `config.yml`
  (blank issue mati, contact link ke Discussions dan situs sekolah);
  semuanya mewajibkan bukti dan memperingatkan soal data pribadi.
- `.github/DISCUSSION_TEMPLATE/` — form diskusi per slug kategori saat ini
  (q-a, general, ideas, show-and-tell); bila slug kategori diganti pengelola, nama file
  ini wajib mengikuti slug baru.
- `scripts/check-docs.sh` — pemeriksaan dokumen yang sama untuk lokal dan CI:
  `sh scripts/check-docs.sh`. `scripts/check-links.sh` cek hidup tautan
  eksternal (jaringan, bukan gerbang). `docs/peninjauan-ci.md` dan
  `docs/runbook-moderasi.md` (usulan, belum disahkan) untuk pengelola.
- `.woodpecker.yaml` — CI Woodpecker (ci.dijoki.in) menjalankan script di
  atas. GitHub Actions sengaja nonaktif; jangan membuat `.github/workflows/`.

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
  diubah dan bukti pemeriksaannya (hasil `scripts/check-docs.sh` / CI).
- Keputusan produk/komunitas (kategori diskusi, moderator, arsip repo,
  branch protection, Wiki/Projects) adalah keputusan pengelola
  organisasi: tulis sebagai issue saran, jangan diterapkan sepihak.
