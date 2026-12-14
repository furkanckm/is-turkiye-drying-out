# Türkiye kuruyor mu?

[English](README.md)

**Türkiye kuruyor. Ne kadar daha kuruyacağı büyük ölçüde emisyonlara bağlı.**

Bu proje, Türkiye'de kuraklığın 1950'lerden bu yana nasıl değiştiğini ve 2100'e kadar nasıl değişebileceğini inceliyor. Gözleme dayalı iklim verisini (ERA5) iklim modeli projeksiyonlarıyla (CMIP6) birleştiriyor. Tamamı R ile yazıldı.

![81 ilde kuraklık değişimi, 2080–2099](output/fig3_province_map.png)

## Bulgular

- **Hava ısınıyor.** 2016–2025 ortalama sıcaklığı 12,7 °C; 1961–1990 normali 10,9 °C.
- **Yağış azalıyor ama düz bir çizgiyle değil.** 2016–2025 yağışı normalin %8 altında. 1956–1965 de bu kadar kuraktı, yani kurumayı tek başına yağış açıklamıyor.
- **Yüzyılın ikinci yarısını emisyonlar belirliyor.** Senaryolar 2040'a kadar yakın gidiyor. 2100'de kuraklık endeksi düşük emisyonda yaklaşık −0,8, yüksek emisyonda −2,7. −2'nin altı aşırı kuraklık demek.
- **Yüksek emisyonda hiçbir il kurtulmuyor.** 2080–2099'da 57 il "aşırı kurak", 24 il "şiddetli kurak" sınıfına giriyor. Düşük emisyonda 56 il "hafif kurak", 25 ilde belirgin değişim yok.

## Yöntem

1. **İndirme:** yıllık sıcaklık ve yağış, üç senaryo için SPEI-12 ve haritalar için ızgara verisi.
2. **Temizlik:** yıllık tek tablo ve her senaryo için kesintisiz 1950–2100 serisi. On yıllık ortalamalar 1961–1990 normaliyle karşılaştırılıyor.
3. **İller:** 0,25° ızgaranın 81 il sınırı içinde alan ağırlıklı ortalaması.
4. **Belirsizlik:** tek çizgi yerine model medyanı ve modellerin %80'ini kapsayan aralık.

SPEI-12, 12 aylık yağışı buharlaşmayla kaybedilebilecek suyla karşılaştırır. Sıfır normal, eksi değer kurak demektir.

## Sınırlar

- Projeksiyon tahmin değildir; modeller tam anlaşmıyor, aralık bu yüzden gösteriliyor.
- İl haritaları SPEI-12'nin 1995–2014 ortalamasından ne kadar uzaklaştığını gösterir. O dönem zaten normale yakındı (ülke ortalaması −0,2), yani kuraklık düzeyi haritadakine yakın ya da biraz daha ağır. Yüksek emisyonda 2080–2099 ülke ortalaması −2,6; bu, aşırı kuraklık demek.
- ERA5 doğrudan istasyon ölçümü değil, gözlemlerle hava modelinin birleşimidir.

Çalıştırma adımları, veri sözlüğü ve kaynaklar: [README.md](README.md)

Furkan Çakmak, Eskişehir Teknik Üniversitesi İstatistik Bölümü
