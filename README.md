# Kütüphane Yönetim Sistemi – MSSQL Veritabanı

Çok şubeli bir kütüphane zinciri için Microsoft SQL Server ile tasarladığım ilişkisel veritabanı. Kitaplar, yazarlar, yayınevleri, şubeler, raflar, envanter, üyeler, personel, ödünç işlemleri, rezervasyonlar, cezalar ve etkinlikler tek bir yapıda tutuluyor.

**21 tablo · 33 ilişki (foreign key) · 4 view · 4 fonksiyon · 4 stored procedure · 3 trigger**

## Kurulum

1. [`kutuphane.sql`](kutuphane.sql) dosyasını SQL Server Management Studio'da açın.
2. Çalıştırın (F5).

Betik `KUTUPHANE` veritabanını oluşturur, bütün nesneleri kurar ve örnek verileri ekler. Aynı adda bir veritabanı zaten varsa hiçbir şey yapmadan durur. Örnek verilerdeki kişiler ve bilgiler hayalidir.

## Veri Modeli

```mermaid
erDiagram
    Ulkeler ||--o{ Sehirler : ""
    Ulkeler ||--o{ Yazarlar : ""
    Sehirler ||--o{ KutuphaneSubeleri : ""
    Sehirler ||--o{ Yayinevleri : ""
    Sehirler ||--o{ Tedarikciler : ""
    KutuphaneSubeleri ||--o{ Personeller : ""
    KutuphaneSubeleri ||--o{ Uyeler : ""
    KutuphaneSubeleri ||--o{ Raflar : ""
    KutuphaneSubeleri ||--o{ Envanter : ""
    KutuphaneSubeleri ||--o{ Etkinlikler : ""
    Roller ||--o{ Personeller : ""
    Yayinevleri ||--o{ Kitaplar : ""
    Kitaplar ||--o{ KitapYazarlari : ""
    Yazarlar ||--o{ KitapYazarlari : ""
    Kitaplar ||--o{ KitapKategorileri : ""
    Kategoriler ||--o{ KitapKategorileri : ""
    Kategoriler ||--o{ Kategoriler : "üst kategori"
    Kitaplar ||--o{ Envanter : ""
    Raflar ||--o{ Envanter : ""
    Tedarikciler ||--o{ Envanter : ""
    Envanter ||--o{ OduncIslemleri : ""
    Uyeler ||--o{ OduncIslemleri : ""
    Personeller ||--o{ OduncIslemleri : ""
    OduncIslemleri ||--o{ CezaIslemleri : ""
    Uyeler ||--o{ CezaIslemleri : ""
    Uyeler ||--o{ Rezervasyonlar : ""
    Kitaplar ||--o{ Rezervasyonlar : ""
```

## Tablolar

| Alan | Tablolar |
|---|---|
| Konum | `Ulkeler`, `Sehirler`, `KutuphaneSubeleri`, `Raflar` |
| Kitap | `Kitaplar`, `Yazarlar`, `KitapYazarlari`, `Kategoriler`, `KitapKategorileri`, `Yayinevleri`, `Kitaplar_Yedek` |
| Stok | `Envanter`, `Tedarikciler` |
| Kişiler | `Uyeler`, `Personeller`, `Roller` |
| İşlemler | `OduncIslemleri`, `Rezervasyonlar`, `CezaIslemleri`, `Etkinlikler` |
| Sistem | `SistemLoglari` |

`Kitaplar`–`Yazarlar` ve `Kitaplar`–`Kategoriler` arasındaki çoka çok ilişkiler ara tablolarla kuruldu. `Kategoriler` tablosu kendi kendine bağlanarak alt/üst kategori hiyerarşisi oluşturuyor.

## View'lar

| View | Ne gösterir |
|---|---|
| `vw_AktifOduncIslemleri` | Üyelerin ödünç işlemleri ve teslim tarihleri (INNER JOIN) |
| `vw_TumUyelerVeIslemGecmisi` | Hiç ödünç almamış olanlar dahil tüm üyeler (LEFT JOIN) |
| `vw_KategoriHiyerarsisi` | Alt ve üst kategoriler (self join, RIGHT JOIN) |
| `vw_SistemUyeOduncDenetimi` | Eşleşmeyen kayıtlar dahil üye–ödünç denetimi (FULL OUTER JOIN) |

## Fonksiyonlar

| Fonksiyon | Tür | Ne yapar |
|---|---|---|
| `fn_KategoriGecikmeCezasiHesapla` | Skaler | Kategorinin günlük cezası × gecikme günü |
| `fn_UyeToplamBorcHesapla` | Skaler | Üyenin iptal edilmemiş cezalarından kalan toplam borç |
| `fn_KitapAramaFiltresi` | Tablo döndüren | Ada ve en düşük baskı yılına göre aktif kitap araması |
| `fn_UyeOdenmemisCezalarListesi` | Tablo döndüren | Üyenin ödenmemiş cezaları |

## Stored Procedure'ler

| Procedure | Ne yapar |
|---|---|
| `sp_UyeEkle` | Yeni üye kaydı |
| `sp_UyeGuncelle` | Üyenin iletişim ve durum bilgilerini günceller |
| `sp_UyeSil` | Üyeyi silmek yerine pasife çeker (soft delete) |
| `sp_UlkeSehirSubeEkle_Transaction` | Ülke, şehir ve şubeyi tek transaction içinde ekler; bir adım hata verirse hepsi geri alınır (TRY/CATCH + ROLLBACK) |

## Trigger'lar

| Trigger | Ne yapar |
|---|---|
| `trg_Kitaplar_AfterInsert` | Eklenen kitabı `Kitaplar_Yedek` tablosuna kopyalar |
| `trg_Kitaplar_AfterUpdate` | Kitap güncellenince yedek tabloyu da günceller |
| `trg_Kitaplar_InsteadOfDelete` | Kitabı gerçekten silmek yerine `SilindiMi = 1` yapar ve yedekte silinme bilgisini işaretler |

## Kullanılan Teknolojiler

- Microsoft SQL Server (Express)
- SQL Server Management Studio
- T-SQL
