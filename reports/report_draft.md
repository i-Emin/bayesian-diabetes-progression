# Diyabet ilerleme skorunun Bayes�i do�rusal regresyonla modellenmesi

�brahim Emin �PEK � IST5123 � Y�ld�z Teknik �niversitesi

## Giri�, literat�r ve ama�

Bir do�rusal modelde katsay�, di�er de�i�kenler sabitken a��klay�c� de�i�kendeki birim farka e�lik eden ortalama yan�t fark�n� ifade eder. Ayn� ortalama yap�s� klasik veya Bayes�i yolla ele al�nabilir. Lindley ve Smith (1972) do�rusal modelde �nsel bilginin kullan�l���n�, Gabry ve arkada�lar� (2019) ise model veriye uydurulduktan sonra g�zlenen verinin modelden �retilen tekrarlarla kar��la�t�r�lmas�n� ele al�r. Diyabet verisi Efron ve arkada�lar�n�n (2004) de�i�ken se�imi �al��mas�ndan gelir. Bu projenin amac�, ba�lang�� VK�'si ile takip skoru aras�ndaki ili�kiyi tahmin etmek, katsay� belirsizli�inin iki yakla��mda nas�l yorumland���n� g�stermek ve �nsel se�imine duyarl�l��� �l�mektir.

## Materyal ve y�ntem

442 ki�inin ba�lang�� ya�, VK� ve ortalama kan bas�nc� �l��mleri ile kategorik cinsiyet kodu kullan�ld�. Yan�t, bir y�l sonraki ilerleme skorudur. Hesaplamada skor 100'e b�l�nd�. Ya�, VK� ve tansiyon s�ras�yla (ya�-50)/10, (VK�-25)/5, (tansiyon-90)/10 olarak kodland�. B�ylece sonu� tablosunda VK� katsay�s� 5 birimlik farka d��en puan olarak geri �l�eklenebilir. T�m modeller ayn� d�rt a��klay�c�y� kullan�r.

Ortalama yap� $E(y_i | x_i)=x_i^T\beta$. Ko�ullu olarak ba��ms�z ve sabit varyansl� normal hatalar varsay�l�r. Ya�, VK� ve tansiyon modele do�rusal girer. Etkile�im terimi kullan�lmaz. Klasik model OLS ile uyarlan�r ve VK� i�in t tabanl� g�ven aral��� hesaplan�r. Bayes�i modelde $v=\sigma^2$ i�in ters gama $(a_0,b_0)=(3,1.28)$ ve $\beta|v \sim N(m_0,vV_0)$ se�ilir. $m_0=(1.5,0,0,0,0)$ olup kesi�im i�in $V_0$ k��egen de�eri 4't�r. Di�er katsay�lar�n k��egen de�erleri geni� �nselde 4, duyarl�l�k modelinde 0.0625'tir. Bu de�erler klinik bilgiden t�retilmi� de�ildir. �ki farkl� d�zenlile�tirme d�zeyinin etkisini g�stermek �zere se�ilmi�tir. Ham skor biriminde VK� katsay�s�n�n marjinal �nsel Student-t �l�ekleri s�ras�yla 130,64 ve 16,33 puand�r. Bunlar da��l�m�n standart sapmas� de�ildir.

Sonsal g�ncellemede $V_n=(V_0^{-1}+X^TX)^{-1}$ ve $m_n=V_n(V_0^{-1}m_0+X^Ty)$. $a_n=a_0+n/2$ ve $b_n$ art�k kareleri ile katsay�n�n �nsel merkezden uzakl���n� i�erir. Marjinal katsay� da��l�m� $2a_n$ serbestlik dereceli Student-t olur. Aral�k bu da��l�m�n %2,5 ve %97,5 dilimlerinden elde edilir. Kapal� bi�imli ��z�m nedeniyle katsay� da��l�m� i�in MCMC gerekmez. S�f�r merkezli �nselde kareli katsay� uzakl���, Hoerl ve Kennard'�n (1970) ridge cezas�na benzer bir k���ltme sa�lar.

�ng�r�de �� model ayn� 10 rassal katta kar��la�t�r�ld�. OLS tahmini ve Bayes�i sonsal �ng�r� ortalamas� �zerinden kat d��� RMSE ve MAE hesapland�. Geni� �nselli model i�in ayr�ca g�zlenen skorun standart sapmas�, %5 ve %95 kantilleri ve �arp�kl���, 2.000 sonsal �ng�r� tekrar�ndaki istatistiklerle kar��la�t�r�ld�.

## Sonu�lar

| Model | VK� fark� ba��na puan (+5 VK�) | %95 aral�k | CV RMSE | CV MAE |
|---|---:|---:|---:|---:|
| Klasik OLS | 42,42 | [35,49; 49,35] | 60,29 | 49,54 |
| Bayes - geni� �nsel | 42,39 | [35,49; 49,28] | 60,29 | 49,54 |
| Bayes - dar �nsel | 40,39 | [33,62; 47,17] | 60,31 | 49,60 |

Klasik aral�k bir g�ven aral���d�r. Ayn� �rnekleme ve aral�k kurma i�lemi tekrarland���nda aral�klar�n yakla��k %95'i ger�ek katsay�y� kapsar. Bayes�i aral�k, g�zlenen veri ve se�ilen model alt�nda katsay�ya ili�kin sonsal olas�l���n %95'ini kapsar. Her iki Bayes�i �nsel alt�nda pozitif katsay�n�n sonsal olas�l��� %99,9'un �zerindedir. Dar �nsel, kestirimi yakla��k 2 puan s�f�ra yakla�t�rd�. OLS modelinin tam verideki $R^2$ de�eri 0,400'd�r.

![VK� �nsel ve sonsal da��l�mlar�](generated/bmi_posterior.png)

## Yeni g�zlem i�in �ng�r� aral�klar�

| Model | %95 aral���n kat d��� kapsamas� | Ortalama aral�k geni�li�i |
|---|---:|---:|
| Klasik OLS | %96,38 | 237,33 puan |
| Bayes - geni� �nsel | %96,15 | 236,21 puan |
| Bayes - dar �nsel | %96,38 | 238,70 puan |

Bu aral�klar yeni ki�inin skoruna aittir. VK� katsay�s� i�in hesaplanan belirsizlik aral�klar�ndan farkl� bir niceli�i �l�er. Toplam kapsama %95'e yak�n olsa da sonsal �ng�r� kontrol� alt kuyrukta ve �arp�kl�kta uyum sorununa i�aret eder.

## Tart��ma ve �neriler

Kat d��� hatalar birbirine yak�nd�r. Bu veri ve modelde �ng�r� �st�nl���n� destekleyen belirgin bir fark g�zlenmedi. Uyum kontrol�nde g�zlenen %5 kantili 51 puan iken model tekrarlar�n�n %95 aral��� yakla��k 11-44 puand�. G�zlenen �arp�kl�k 0,438 iken tekrar aral��� yakla��k -0,135-0,311 idi. Normal ve sabit varyansl� model alt kuyru�u ve asimetriyi s�n�rl� temsil ediyor. %95 �st kantil ve standart sapma ise belirtilen kontrol aral�klar� i�inde kald�. Sonraki ad�mlar farkl� yan�t da��l�mlar�n�, VK� i�in do�rusal olmayan terimleri ve ek serum �l��mleriyle d�zeltilmi� katsay� duyarl�l���n� incelemektir. D�� kohort do�rulamas� yap�lmad�. Sonu� �al��madaki hasta verisine ve modele ko�ullu bir ili�kidir; g�zlemsel tasar�m nedensel yorum i�in yeterli de�ildir.

## Kaynaklar

[Bibliyografya ve literat�r matrisi](literature_matrix.md)
