# Türkiye kuruyor mu?

[English](README.md)

Evet. Ne kadar daha kuruyacağı büyük ölçüde emisyonlara bağlı.

Önce 1950'lerden bugüne sıcaklığa ve yağışa baktım, sonra iklim modellerinin 2100'e kadar ne öngördüğüne. Bunu hem ülke geneli hem de 81 il için yaptım. Projenin tamamı R ile yazıldı ve ham veriden yeniden çalıştırılabiliyor.

[![Proje afişi](poster/poster.png)](poster/poster.pdf)

Afişin A1 PDF hâli: [poster/poster.pdf](poster/poster.pdf)

![81 ilde kuraklık değişimi, 2080–2099](output/fig3_province_map.png)

Haritalar, her ilin kuraklık endeksinin 2080–2099'da 1995–2014'e göre ne kadar değiştiğini gösteriyor. Yüksek emisyonda 57 il "aşırı kurak", kalan 24 il "şiddetli kurak" sınıfına giriyor. Düşük emisyonda 56 il "hafif kurak", 25 ilde belirgin değişim yok. İki durumda da belirgin biçimde ıslaklaşan il yok.

Yüksek emisyonda en çok kuruyan beş il Afyonkarahisar, Denizli, Uşak, Eskişehir ve Konya. En az kuruyan Rize'de bile endeks 1,6 düşüyor.

![En çok ve en az etkilenen iller](output/fig5_provinces.png)

## Bugüne kadar ne oldu?

![Sıcaklık şeritleri, 1950–2025](output/fig4_temperature_stripes.png)

Her şerit bir yıl. 1998'den beri normalden soğuk geçen tek yıl 2011.

![On yıllık yağış ve sıcaklık](output/fig1_decadal_precip_temp.png)

Son on yılın (2016–2025) ortalaması 12,7 °C. 1961–1990 normali 10,9 °C'ydi ve artışın çoğu 1990'ların ortasından sonra geldi.

Yağış bu kadar düzenli değil. 2016–2025'te normalin %8 altındaydı, ama 1956–1965 de o kadar kuraktı. Yani kurumayı tek başına yağış açıklamıyor. Sıcaklığın da payı var, çünkü ısınan hava topraktan daha çok su çekiyor.

## Bundan sonra ne olabilir?

![SPEI-12 senaryoları](output/fig2_spei_scenarios.png)

Grafikteki SPEI-12, 12 aylık yağışı buharlaşmayla kaybedilebilecek suyla karşılaştıran bir kuraklık endeksi. Sıfır normal, eksi değerler kurak, −2'nin altı aşırı kurak.

Üç emisyon senaryosu yaklaşık 2040'a kadar yakın gidiyor, sonra ayrılıyor. 2100'de düşük emisyon çizgisi −0,9, yüksek emisyon çizgisi −2,8 civarında. Yüksek emisyon çizgisi −2'yi 2070 dolaylarında geçiyor.

## Nasıl yaptım?

- Sıcaklık ve yağış ERA5'ten geliyor. On yıllık ortalamalarını alıp 1961–1990 normaliyle karşılaştırdım.
- Kuraklık endeksi CMIP6 iklim modellerinden. Çizgiler beş yıllık ortalamayla yumuşatılmış model medyanı, gölge modellerin ortadaki %80'i.
- Haritalar için 0,25° ızgaranın her il sınırı içindeki alan ağırlıklı ortalamasını hesapladım.

## Akılda tutulması gerekenler

- Bunlar senaryo, tahmin değil. Modeller birbiriyle tam anlaşmıyor, gölge ne kadar ayrıştıklarını gösteriyor.
- Haritalar kuraklık düzeyini değil, değişimi gösteriyor. 1995–2014 zaten biraz kuraktı (ülke ortalaması −0,2), yani gerçek düzey haritadakine yakın ya da biraz daha kurak. Yüksek emisyonda 2080–2099 ülke ortalaması −2,6.
- ERA5 gözlemleri bir hava modeliyle birleştirir, doğrudan istasyon ölçümü değildir.
- Yağıştaki düşüş istatistiksel olarak anlamlı değil (doğrusal regresyonun eğimi için t testi, 1976–2025, p = 0,13). Sıcaklıktaki artış anlamlı (p < 0,001).

Çalıştırma adımları, veri dosyaları ve kaynaklar: [README.md](README.md)

Furkan Çakmak, Eskişehir Teknik Üniversitesi İstatistik Bölümü
