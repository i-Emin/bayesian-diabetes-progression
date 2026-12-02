# Yeniden üretme

Proje kökünden `Rscript scripts/analyze.R` çalıştır. Analiz R 4.5.2 ile doğrulandı ve ek paket gerektirmiyor. `data/diabetes.tsv` bulunmazsa betik kaynak sayfadaki dosyayı indirir.

Katsayı tablosu, çapraz doğrulama hataları, sonsal öngörü tanıları ve grafikler `reports/generated/` dizinine yazılır. Çapraz doğrulama tohumu 5123, sonsal öngörü simülasyonu tohumu 5124. Çapraz doğrulama her gözlemi bir kez değerlendirme katında tutar. Çıkarım tabloları tam veriyle, performans tabloları kat dışı öngörülerle hesaplanır.


Kat dışı %95 öngörü aralıkları için gözlenen kapsama oranı ve ortalama genişlik de CV tablosuna yazılır. OLS aralığı klasik t öngörü aralığıdır. Bayesçi aralık, yeni gözleme ait marjinal Student-t sonsal öngörü dağılımından gelir. Ham TSV Git tarafından izlenmez. Çevrimdışı tekrar için kaynak TSV dosyasını `data/diabetes.tsv` olarak yerleştir.
