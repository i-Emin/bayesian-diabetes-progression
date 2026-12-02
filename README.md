# Bayes�i Do�rusal Regresyon � IST5123

**Diyabet ilerleme skorunun Bayes�i do�rusal regresyonla modellenmesi**  
�brahim Emin �PEK � Y�ld�z Teknik �niversitesi � 7 Aral�k 2026

## Ara�t�rma sorusu

Ya�, cinsiyet ve ortalama kan bas�nc� sabitken ba�lang��taki VK�'deki 5 birimlik fark, bir y�l sonraki diyabet ilerleme skoruyla nas�l ili�kili?

Klasik �oklu do�rusal regresyon kar��la�t�rma modelidir. Ana y�ntem, normal olabilirlik ile normal-ters gama e�lenik �nsellerinden elde edilen Bayes�i do�rusal regresyondur. Ayn� de�i�kenleri ve �apraz do�rulama katlar�n� kullanan modeller, hem katsay� ��kar�m� hem de nokta �ng�r�s� bak�m�ndan kar��la�t�r�l�r.

## �lk �al��t�rma

Bayes�i ana modelde VK�'deki 5 birimlik fark i�in sonsal ortalama **+42,39 puan** ve %95 inan�l�rl�k aral��� **[35,49; 49,28]**. Klasik tahmin **+42,42** ve %95 g�ven aral��� **[35,49; 49,35]**. 10 katl� �apraz do�rulamada iki modelin RMSE'si iki ondal�kta **60,29**. Bu �rnekte Bayes�i yakla��m�n sunumdaki esas katk�s� katsay� belirsizli�inin olas�l�ksal yorumu ve �nsel duyarl�l�k incelemesidir.

| Dosya | ��erik |
|---|---|
| [REPRODUCE.md](REPRODUCE.md) | �al��t�rma ve sonu�lar� yeniden �retme |
| [data/README.md](data/README.md) | Veri kayna�� ve de�i�kenler |
| [scripts/analyze.R](scripts/analyze.R) | R analizi ve g�rseller |
| [reports/literature_matrix.md](reports/literature_matrix.md) | Bir kitap ve be� hakemli makale |
| [reports/report_draft.md](reports/report_draft.md) | Y�ntem, bulgular ve tart��ma |
| [reports/generated/](reports/generated/) | Hesaplanan tablolar ve tan� grafikleri |

