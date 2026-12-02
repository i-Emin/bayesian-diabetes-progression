# Bayesçi Doğrusal Regresyon · IST5123

**Diyabet ilerleme skorunun Bayesçi doğrusal regresyonla modellenmesi**  
İbrahim Emin İPEK · Yıldız Teknik Üniversitesi · 7 Aralık 2026

## Araştırma sorusu

Yaş, cinsiyet ve ortalama kan basıncı sabitken başlangıçtaki VKİ'deki 5 birimlik fark, bir yıl sonraki diyabet ilerleme skoruyla nasıl ilişkili?

Klasik çoklu doğrusal regresyon karşılaştırma modelidir. Ana yöntem, normal olabilirlik ile normal–ters gama eşlenik önsellerinden elde edilen Bayesçi doğrusal regresyondur. Aynı değişkenleri ve çapraz doğrulama katlarını kullanan modeller, hem katsayı çıkarımı hem de nokta öngörüsü bakımından karşılaştırılır.

## İlk çalıştırma

Bayesçi ana modelde VKİ'deki 5 birimlik fark için sonsal ortalama **+42,39 puan** ve %95 inanılırlık aralığı **[35,49; 49,28]**. Klasik tahmin **+42,42** ve %95 güven aralığı **[35,49; 49,35]**. 10 katlı çapraz doğrulamada iki modelin RMSE'si iki ondalıkta **60,29**. Bu örnekte Bayesçi yaklaşımın sunumdaki esas katkısı katsayı belirsizliğinin olasılıksal yorumu ve önsel duyarlılık incelemesidir.

| Dosya | İçerik |
|---|---|
| [REPRODUCE.md](REPRODUCE.md) | Çalıştırma ve sonuçları yeniden üretme |
| [data/README.md](data/README.md) | Veri kaynağı ve değişkenler |
| [scripts/analyze.R](scripts/analyze.R) | R analizi ve görseller |
| [reports/literature_matrix.md](reports/literature_matrix.md) | Bir kitap ve beş hakemli makale |
| [reports/report_draft.md](reports/report_draft.md) | Yöntem, bulgular ve tartışma |
| [reports/generated/](reports/generated/) | Hesaplanan tablolar ve tanı grafikleri |


## Ek model deneyi

Altı serum ölçümü eklendiğinde kat dışı RMSE Bayesçi modelde 60,29'dan 54,66'ya, OLS'de 60,29'dan 54,66'ya indi. VKİ kare terimi Bayesçi RMSE'yi 54,49'a indirdi. Aynı katlardaki bu küçük ek fark keşifsel bir bulgudur. [Karşılaştırma tablosu](reports/generated/extended_cv_metrics.csv) · [R betiği](scripts/extend_models.R)
