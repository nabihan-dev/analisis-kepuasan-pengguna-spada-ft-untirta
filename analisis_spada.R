# ============================================================
# Analisis Tingkat Kepuasan Pengguna SPADA di Fakultas Teknik UNTIRTA
# PBL Statistika - Kelompok 3 (B26)
# Bahasa: R
#
# Paket yang dibutuhkan (pasang sekali saja):
#   install.packages(c("lmtest", "car"))
# ============================================================

library(lmtest)  # bptest, dwtest, resettest
library(car)     # vif

# ---- 1. Baca data -------------------------------------------
# Letakkan file CSV di folder yang sama dengan skrip ini,
# atau atur folder kerja dengan setwd("lokasi/folder").
df <- read.csv("Analisis_tingkat_kepuasan_pengguna_SEPADA.csv",
               check.names = FALSE, stringsAsFactors = FALSE,
               fileEncoding = "UTF-8")
n <- nrow(df)
cat("Jumlah responden:", n, "\n")

# ---- 2. Ubah jawaban Likert menjadi skor 1-5 ----------------
# Kolom 1-4 : Timestamp, Jurusan, Angkatan, Frekuensi
# Kolom 5-20: 16 pernyataan (X1, X2, X3, Y masing-masing 4 item)
skor <- c("sangat tidak setuju" = 1, "sangat tidak" = 1,
          "tidak setuju" = 2, "netral" = 3,
          "setuju" = 4, "sangat setuju" = 5)

L <- as.data.frame(lapply(df[, 5:20], function(x) {
  unname(skor[tolower(trimws(x))])
}))
names(L) <- c(paste0("X1.", 1:4), paste0("X2.", 1:4),
              paste0("X3.", 1:4), paste0("Y.", 1:4))
stopifnot(!anyNA(L))  # berhenti jika ada jawaban yang tidak terbaca

grup <- list(X1 = names(L)[1:4], X2 = names(L)[5:8],
             X3 = names(L)[9:12], Y  = names(L)[13:16])

# ---- 3. Validitas dan reliabilitas --------------------------
t_krit <- qt(0.975, n - 2)
r_tabel <- t_krit / sqrt(n - 2 + t_krit^2)
cat("\nr tabel (alpha 5%):", round(r_tabel, 4), "\n")

cronbach_alpha <- function(d) {
  k <- ncol(d)
  k / (k - 1) * (1 - sum(apply(d, 2, var)) / var(rowSums(d)))
}

for (g in names(grup)) {
  d <- L[, grup[[g]]]
  total <- rowSums(d)
  cat("\nVariabel", g, "- Cronbach's alpha =",
      round(cronbach_alpha(d), 3), "\n")
  for (i in grup[[g]]) {
    r <- cor(L[[i]], total - L[[i]])  # korelasi item-total terkoreksi
    cat("  ", i, ": r =", round(r, 3),
        ifelse(r > r_tabel, "(valid)", "(TIDAK valid)"), "\n")
  }
}

# ---- 4. Skor variabel (rata-rata item) & deskriptif ---------
D <- data.frame(
  X1 = rowMeans(L[, grup$X1]),
  X2 = rowMeans(L[, grup$X2]),
  X3 = rowMeans(L[, grup$X3]),
  Y  = rowMeans(L[, grup$Y])
)
cat("\n--- Statistik deskriptif ---\n")
print(round(sapply(D, function(x) c(mean = mean(x), sd = sd(x),
                                     min = min(x), max = max(x))), 3))
cat("\n--- Korelasi antarvariabel ---\n")
print(round(cor(D), 3))

# ---- 5. Regresi linear berganda -----------------------------
model <- lm(Y ~ X1 + X2 + X3, data = D)
cat("\n--- Hasil regresi ---\n")
print(summary(model))

# Koefisien standar (beta)
beta <- coef(model)[-1] * sapply(D[, c("X1", "X2", "X3")], sd) / sd(D$Y)
cat("\nBeta standar:\n"); print(round(beta, 3))

# ---- 6. Uji asumsi ------------------------------------------
res <- residuals(model)
cat("\n--- Uji asumsi ---\n")
print(shapiro.test(res))                         # normalitas
print(bptest(model))                             # heteroskedastisitas
print(dwtest(model))                             # autokorelasi
print(resettest(model, power = 2:3, type = "fitted"))  # spesifikasi model
cat("\nVIF (multikolinearitas):\n"); print(round(vif(model), 3))

# ---- 7. Outlier ---------------------------------------------
cat("\nJumlah |residual terstandar| > 3:", sum(abs(rstandard(model)) > 3), "\n")
cat("Cook's distance maksimum:", round(max(cooks.distance(model)), 3), "\n")

# ---- 8. Evaluasi prediksi: RMSE validasi silang 5-fold ------
set.seed(42)
k <- 5
fold <- sample(rep(1:k, length.out = n))
pred <- numeric(n)
for (i in 1:k) {
  m <- lm(Y ~ X1 + X2 + X3, data = D[fold != i, ])
  pred[fold == i] <- predict(m, newdata = D[fold == i, ])
}
rmse <- sqrt(mean((D$Y - pred)^2))
cat("\nRMSE validasi silang 5-fold:", round(rmse, 3), "\n")
