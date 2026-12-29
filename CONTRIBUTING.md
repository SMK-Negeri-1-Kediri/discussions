# Berkontribusi — discussions

Repo ini menampung dokumen pendukung ruang diskusi SMK Negeri 1 Kediri.
Diskusi berlangsung di tab **Discussions**; perubahan dokumen diusulkan
lewat **Issues** dan **Pull Request**.

## Sebelum menulis

- Diskusi/issue di sini **publik**. Jangan cantumkan data pribadi
  (telepon, alamat, NIS/NISN, kata sandi, data orang lain). Laporan
  sensitif sampaikan lewat kanal resmi sekolah:
  https://smkn1kediri.sch.id/
- Baca aturan perilaku di [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md).

## Membuka issue

Gunakan template yang tersedia (laporan bug, usulan fitur, audit).
Sertakan bukti yang bisa dicek ulang: path file dan nomor baris, kutipan
isi, tautan diskusi/issue terkait, atau langkah reproduksi. Klaim tanpa
bukti akan diminta dilengkapi dulu.

## Mengusulkan perubahan dokumen

1. Fork atau buat branch, ubah dokumen secukupnya, jangan menimpa isi
   yang masih berlaku.
2. Pastikan dokumen wajib tetap ada dan tidak kosong — CI Woodpecker
   (`.woodpecker.yaml`, ci.dijoki.in) memeriksanya; GitHub Actions
   sengaja tidak dipakai.
3. Buka pull request yang menjelaskan alasan perubahan dan file yang
   diubah.

Perintah build/test aplikasi: tidak ada, repo ini hanya dokumen.
Pemeriksaan lokal yang setara CI belum terverifikasi sebagai perintah
resmi; yang terbukti adalah pipeline Woodpecker di `.woodpecker.yaml`.
