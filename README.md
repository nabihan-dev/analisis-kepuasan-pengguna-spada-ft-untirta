# Analisis Tingkat Kepuasan Pengguna SPADA di Fakultas Teknik UNTIRTA

Project Based Learning - Mata Kuliah Statistika

Dosen Pengampu: Ferdian Bangkit Wijaya, S.Stat., M.Si.

Universitas Sultan Ageng Tirtayasa

## Kelompok 3 (B26)

- Nabihan Ahza (3337260143)
- Fatur Rahman (3337260144)
- Muhamad Noval (3337260154)
- Muhamad Faisal (3337260093)
- Achmad Abroar (3337260017)

## Tujuan

Menguji pengaruh kemudahan penggunaan, kinerja sistem, dan fitur terhadap kepuasan mahasiswa Fakultas Teknik UNTIRTA pengguna SPADA.

## Variabel

- **Y** : Kepuasan pengguna (4 pernyataan)
- **X1** : Kemudahan penggunaan (4 pernyataan)
- **X2** : Kinerja dan stabilitas sistem (4 pernyataan)
- **X3** : Fitur (4 pernyataan)

Seluruh pernyataan memakai skala Likert 1-5 (1 = Sangat tidak setuju, 5 = Sangat setuju).

## Data

- Sumber: kuesioner online (Google Form)
- Responden: 51 mahasiswa Fakultas Teknik UNTIRTA pengguna SPADA
- Periode pengisian: 27 November - 5 Desember 2026

## Metode Analisis

- Uji validitas dan reliabilitas kuesioner
- Regresi linear berganda (uji F, uji t, dan R²) pada taraf signifikansi 5%
- Uji asumsi klasik
- Perangkat: R

## Isi Repositori

- `Analisis_tingkat_kepuasan_pengguna_SEPADA.csv` : hasil survei kuesioner online
- `analisis_spada.R` : kode analisis (R)
- `kuesioner_spada.pdf` : kuesioner penelitian

## Cara Menjalankan

1. Letakkan file CSV dan `analisis_spada.R` di folder yang sama.
2. Pasang paket yang dibutuhkan di R:
   ```r
   install.packages(c("lmtest", "car"))
   ```
3. Buka `analisis_spada.R` di R atau RStudio, lalu jalankan seluruh skrip (Source).

Hasil analisis akan tampil di Console.


Hasil analisis akan tampil di Console.
