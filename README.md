# İstanbul’da uluslararası bir forum için %10 kur payı yeterli mi?

**Hayır.** Bu örnekte 10.000 avroluk beş ödeme için 2 Ocak’ta ayrılan 364.523 TL, ödeme günlerinin kurlarıyla 416.852,44 TL’ye çıkıyor. %10 yedek dahil bütçe 400.975,30 TL. **Açık 15.877,14 TL.**

Uluslararası bir politika forumunun koordinatörü, hangi sözleşmeyi önce gözden geçirmeli? Yalnızca avro ödemelerini ele aldım. Tutarları sabit tutarak kurun tek başına etkisini ölçtüm.

| Ödeme | Tutar (€) | 2025 ödeme tarihi | Ek maliyet (TL) |
|---|---:|---|---:|
| Uçuşlar | 3.200 | 3 Mart | 5.428,48 |
| Otel kaporası | 1.200 | 3 Mart | 2.035,68 |
| Simultane çeviri | 1.600 | 2 Mayıs | 11.672,48 |
| Otel bakiyesi | 2.800 | 2 Haziran | 23.234,96 |
| Konuşmacılar | 1.200 | 2 Haziran | 9.957,84 |

### Koordinatöre öneri

En yüksek fatura uçuşlar olsa da toplam farkın %44,4’ü otel bakiyesinden geliyor. Otelle TL cinsinden sabit fiyat seçeneği görüşülmeli. Teklifi değerlendirirken iptal şartları ve sabit fiyat için istenen ek bedel de karşılaştırılmalı. Geçmişte hangi günün ucuz olduğunu bilmek gelecekteki kuru tahmin etmeye yetmez.

### Nasıl kontrol edilir?

- [Excel dosyasını indir](./budget.xlsx?raw=true). Mavi hücreler senaryo girdileridir. E13’ü %15 yapınca açık sıfıra iner. %0 yapınca 52.329,44 TL olur.
- [SQL sorgularını incele](analysis.sql). Python 3 ile proje klasöründe `python run.py` çalıştır. Ek paket gerekmez. SQL ilk senaryoyu hesaplar, Excel değişikliklerini okumaz.
- Plan = avro tutarı × 2 Ocak kuru. Maliyet = avro tutarı × ödeme günü kuru. Sapma = toplam fark / toplam plan. Yedek bütçe plan üzerinden hesaplanır. Toplam sapma %14,36’dır.

### Kaynak ve sınırlar

[Avrupa Merkez Bankası günlük kur arşivi](https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist.zip) içindeki TRY sütunundan dört tarih seçildi. Kurlar bir avronun TL karşılığıdır. Etkinlik, faturalar, tarihler ve %10 varsayımı örnektir. Banka makası, komisyonlar ve yerel giderler hariçtir.

**English summary** · An Istanbul policy forum faces a TRY 15,877.14 shortfall after a 10% reserve. The final hotel payment accounts for 44.4% of the exchange-rate variance. Compare a fixed TRY quote with the EUR contract before committing.
