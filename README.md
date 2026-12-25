# prompt-fix

Skill untuk [Claude Code](https://code.claude.com): tulis pertanyaan seberantakan apa pun, dirapikan dulu jadi brief yang jelas, baru diriset dengan subagent ringan.

## Cara kerja

1. **Rapikan**: tulisan bebas diubah jadi brief (tujuan, konteks, pertanyaan, batasan, bentuk hasil, asumsi).
2. **Pilih ukuran**: 0, 2, atau maksimal 4 subagent, sesuai beratnya pertanyaan.
3. **Cari**: subagent `research-scout` berjalan paralel, memakai model Haiku, hanya bisa mencari dan membaca web, maksimal 6 panggilan tool.
4. **Cek**: hanya klaim yang menentukan kesimpulan yang diperiksa ulang.
5. **Lapor**: jawaban singkat, temuan bersumber, dan hal yang belum pasti.

Batas jumlah tool dan kata ditulis sebagai instruksi, bukan dikunci oleh sistem.

## Pasang

Clone atau download repo ini, lalu jalankan (macOS / Linux):

```bash
bash install.sh
```

Windows (PowerShell):

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

## Pakai

```
/prompt-fix <tulis aja bebas>
/prompt-fix rapiin <tulis aja bebas>    # cuma merapikan, tanpa riset
```

## Contoh bentuk hasil

Input:

```
/prompt-fix rapiin mau bikin web buat jualan kecil2an, bingung pake vercel apa netlify apa cloudflare pages, yg gratisan aja, takutnya tiba2 ditagih
```

Kira-kira hasilnya (ilustrasi, susunan kata bisa berbeda):

```
TUJUAN: Memilih hosting gratis untuk web jualan kecil tanpa risiko tagihan mendadak.
PERTANYAAN:
1. Apakah paket gratis Vercel, Netlify, dan Cloudflare Pages boleh dipakai untuk jualan?
2. Apa batas paket gratis masing-masing?
3. Apa yang terjadi kalau batasnya terlewati: berhenti atau ditagih?
BATASAN: hanya paket gratis
BENTUK HASIL: perbandingan singkat dan satu rekomendasi
ASUMSI: trafik masih kecil; belum ada framework tertentu
```

## Isi repo

```
skills/prompt-fix/SKILL.md   instruksi utama
skills/prompt-fix/evals/     3 test case
agents/research-scout.md        subagent pencari
install.sh, install.ps1         pemasang
```

Test case bisa dijalankan dari folder skill dengan `claude plugin eval .` (memakai kuota).
