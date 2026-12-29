# Berkontribusi — discussions

Repo ini menampung dokumen pendukung ruang diskusi SMK Negeri 1 Kediri.
Diskusi berlangsung di tab
[Discussions](https://github.com/SMK-Negeri-1-Kediri/discussions/discussions);
perubahan dokumen diusulkan lewat
[Issues](https://github.com/SMK-Negeri-1-Kediri/discussions/issues) dan
Pull Request. Pertanyaan umum tempatnya di Discussions, bukan Issues —
lihat [`SUPPORT.md`](SUPPORT.md).

## Sebelum menulis

- Diskusi/issue di sini **publik**. Jangan cantumkan data pribadi
  (telepon, alamat, NIS/NISN, kata sandi, foto/lokasi siswa, data orang
  lain). Bukti berupa tangkapan layar wajib disamarkan dulu. Laporan
  sensitif sampaikan lewat kanal resmi sekolah:
  https://smkn1kediri.sch.id/ — lihat [`SECURITY.md`](SECURITY.md).
- Baca aturan perilaku di [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md).

## Membuka issue

Gunakan template yang tersedia (laporan bug, usulan fitur, audit).
Sertakan bukti yang bisa dicek ulang: path file dan nomor baris, kutipan
isi, tautan diskusi/issue terkait, atau langkah reproduksi. Klaim tanpa
bukti akan diminta dilengkapi dulu.

## Mengusulkan perubahan dokumen

1. Fork atau buat branch, ubah dokumen secukupnya, jangan menimpa isi
   yang masih berlaku.
2. Jalankan pemeriksaan yang sama dengan CI, dari akar repo:

   ```sh
   sh scripts/check-docs.sh
   ```

   Script itu memeriksa dokumen wajib, frontmatter template, tautan
   relatif, dan pola secret yang jelas. CI Woodpecker
   (`.woodpecker.yaml`, ci.dijoki.in) menjalankan script yang sama;
   GitHub Actions sengaja tidak dipakai.
3. Buka pull request yang menjelaskan alasan perubahan dan file yang
   diubah.

Perintah build/test aplikasi: tidak ada, repo ini hanya dokumen.
