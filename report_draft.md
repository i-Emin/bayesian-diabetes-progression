# Diyabet ilerleme skorunun Bayesçi doğrusal regresyonla modellenmesi

İbrahim Emin İPEK · IST5123 · Yıldız Teknik Üniversitesi

## Giriş, literatür ve amaç

Bir doğrusal modelde katsayı, diğer değişkenler sabitken açıklayıcı değişkendeki birim farka eşlik eden ortalama yanıt farkını ifade eder. Aynı ortalama yapısı klasik veya Bayesçi yolla ele alınabilir. Lindley ve Smith (1972) doğrusal modelde önsel bilginin kullanılışını, Gabry ve arkadaşları (2019) ise model veriye uydurulduktan sonra gözlenen verinin modelden üretilen tekrarlarla karşılaştırılmasını ele alır. Diyabet verisi Efron ve arkadaşlarının (2004) değişken seçimi çalışmasından gelir. Bu projenin amacı, başlangıç VKİ'si ile takip skoru arasındaki ilişkiyi tahmin etmek, katsayı belirsizliğinin iki yaklaşımda nasıl yorumlandığını göstermek ve önsel seçimine duyarlılığı ölçmektir.

## Materyal ve yöntem

442 kişinin başlangıç yaş, VKİ ve ortalama kan basıncı ölçümleri ile kategorik cinsiyet kodu kullanıldı. Yanıt, bir yıl sonraki ilerleme skorudur. Hesaplamada skor 100'e bölündü. Yaş, VKİ ve tansiyon sırasıyla (yaş−50)/10, (VKİ−25)/5, (tansiyon−90)/10 olarak kodlandı. Böylece sonuç tablosunda VKİ katsayısı 5 birimlik farka düşen puan olarak geri ölçeklenebilir. Tüm modeller aynı dört açıklayıcıyı kullanır.

Ortalama yapı $E(y_i | x_i)=x_i^T\beta$. Koşullu olarak bağımsız ve sabit varyanslı normal hatalar varsayılır. Yaş, VKİ ve tansiyon modele doğrusal girer. Etkileşim terimi kullanılmaz. Klasik model OLS ile uyarlanır ve VKİ için t tabanlı güven aralığı hesaplanır. Bayesçi modelde $v=\sigma^2$ için ters gama $(a_0,b_0)=(3,1.28)$ ve $\beta|v \sim N(m_0,vV_0)$ seçilir. $m_0=(1.5,0,0,0,0)$ olup kesişim için $V_0$ köşegen değeri 4'tür. Diğer katsayıların köşegen değerleri geniş önselde 4, duyarlılık modelinde 0.0625'tir. Bu değerler klinik bilgiden türetilmiş değildir. İki farklı düzenlileştirme düzeyinin etkisini göstermek üzere seçilmiştir. Ham skor biriminde VKİ katsayısının marjinal önsel Student-t ölçekleri sırasıyla 130,64 ve 16,33 puandır. Bunlar dağılımın standart sapması değildir.

Sonsal güncellemede $V_n=(V_0^{-1}+X^TX)^{-1}$ ve $m_n=V_n(V_0^{-1}m_0+X^Ty)$. $a_n=a_0+n/2$ ve $b_n$ artık kareleri ile katsayının önsel merkezden uzaklığını içerir. Marjinal katsayı dağılımı $2a_n$ serbestlik dereceli Student-t olur. Aralık bu dağılımın %2,5 ve %97,5 dilimlerinden elde edilir. Kapalı biçimli çözüm nedeniyle katsayı dağılımı için MCMC gerekmez. Sıfır merkezli önselde kareli katsayı uzaklığı, Hoerl ve Kennard'ın (1970) ridge cezasına benzer bir küçültme sağlar.

Öngörüde üç model aynı 10 rassal katta karşılaştırıldı. OLS tahmini ve Bayesçi sonsal öngörü ortalaması üzerinden kat dışı RMSE ve MAE hesaplandı. Geniş önselli model için ayrıca gözlenen skorun standart sapması, %5 ve %95 kantilleri ve çarpıklığı, 2.000 sonsal öngörü tekrarındaki istatistiklerle karşılaştırıldı.

## Sonuçlar

| Model | VKİ farkı başına puan (+5 VKİ) | %95 aralık | CV RMSE | CV MAE |
|---|---:|---:|---:|---:|
| Klasik OLS | 42,42 | [35,49; 49,35] | 60,29 | 49,54 |
| Bayes — geniş önsel | 42,39 | [35,49; 49,28] | 60,29 | 49,54 |
| Bayes — dar önsel | 40,39 | [33,62; 47,17] | 60,31 | 49,60 |

Klasik aralık bir güven aralığıdır. Aynı örnekleme ve aralık kurma işlemi tekrarlandığında aralıkların yaklaşık %95'i gerçek katsayıyı kapsar. Bayesçi aralık, gözlenen veri ve seçilen model altında katsayıya ilişkin sonsal olasılığın %95'ini kapsar. Her iki Bayesçi önsel altında pozitif katsayının sonsal olasılığı %99,9'un üzerindedir. Dar önsel, kestirimi yaklaşık 2 puan sıfıra yaklaştırdı. OLS modelinin tam verideki $R^2$ değeri 0,400'dür.

![VKİ önsel ve sonsal dağılımları](generated/bmi_posterior.png)

## Yeni gözlem için öngörü aralıkları

| Model | %95 aralığın kat dışı kapsaması | Ortalama aralık genişliği |
|---|---:|---:|
| Klasik OLS | %96,38 | 237,33 puan |
| Bayes — geniş önsel | %96,15 | 236,21 puan |
| Bayes — dar önsel | %96,38 | 238,70 puan |

Bu aralıklar yeni kişinin skoruna aittir. VKİ katsayısı için hesaplanan belirsizlik aralıklarından farklı bir niceliği ölçer. Toplam kapsama %95'e yakın olsa da sonsal öngörü kontrolü alt kuyrukta ve çarpıklıkta uyum sorununa işaret eder.

## Tartışma ve öneriler

Kat dışı hatalar birbirine yakındır. Bu veri ve modelde öngörü üstünlüğünü destekleyen belirgin bir fark gözlenmedi. Uyum kontrolünde gözlenen %5 kantili 51 puan iken model tekrarlarının %95 aralığı yaklaşık 11–44 puandı. Gözlenen çarpıklık 0,438 iken tekrar aralığı yaklaşık −0,135–0,311 idi. Normal ve sabit varyanslı model alt kuyruğu ve asimetriyi sınırlı temsil ediyor. %95 üst kantil ve standart sapma ise belirtilen kontrol aralıkları içinde kaldı. Sonraki adımlar farklı yanıt dağılımlarını, VKİ için doğrusal olmayan terimleri ve ek serum ölçümleriyle düzeltilmiş katsayı duyarlılığını incelemektir. Dış kohort doğrulaması yapılmadı. Sonuç çalışmadaki hasta verisine ve modele koşullu bir ilişkidir; gözlemsel tasarım nedensel yorum için yeterli değildir.

## Kaynaklar

[Bibliyografya ve literatür matrisi](literature_matrix.md)
