# Yeniden �retme

Proje k�k�nden `Rscript scripts/analyze.R` �al��t�r. Analiz R 4.5.2 ile do�ruland� ve ek paket gerektirmiyor. `data/diabetes.tsv` bulunmazsa betik kaynak sayfadaki dosyay� indirir.

Katsay� tablosu, �apraz do�rulama hatalar�, sonsal �ng�r� tan�lar� ve grafikler `reports/generated/` dizinine yaz�l�r. �apraz do�rulama tohumu 5123, sonsal �ng�r� sim�lasyonu tohumu 5124. �apraz do�rulama her g�zlemi bir kez de�erlendirme kat�nda tutar. ��kar�m tablolar� tam veriyle, performans tablolar� kat d��� �ng�r�lerle hesaplan�r.


Kat d��� %95 �ng�r� aral�klar� i�in g�zlenen kapsama oran� ve ortalama geni�lik de CV tablosuna yaz�l�r. OLS aral��� klasik t �ng�r� aral���d�r. Bayes�i aral�k, yeni g�zleme ait marjinal Student-t sonsal �ng�r� da��l�m�ndan gelir. Ham TSV Git taraf�ndan izlenmez. �evrimd��� tekrar i�in kaynak TSV dosyas�n� `data/diabetes.tsv` olarak yerle�tir.
