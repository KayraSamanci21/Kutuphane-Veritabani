/*
    KUTUPHANE - KÃ¼tÃ¼phane YÃ¶netim Sistemi veritabanÄ±

    SQL Server Management Studio'da aÃ§Ä±p Ã§alÄ±ÅŸtÄ±rÄ±n (F5).
    Betik KUTUPHANE veritabanÄ±nÄ± oluÅŸturur; tablolarÄ±, iliÅŸkileri,
    view, fonksiyon, stored procedure ve trigger'larÄ± kurar ve Ã¶rnek verileri ekler.
    Ã–rnek verilerdeki kiÅŸiler ve bilgiler hayalidir.
    KUTUPHANE adÄ±nda bir veritabanÄ± zaten varsa hiÃ§bir ÅŸey yapmadan durur.
*/

IF DB_ID(N'KUTUPHANE') IS NOT NULL
BEGIN
    RAISERROR(N'KUTUPHANE veritabanÄ± zaten var. Mevcut verileri korumak iÃ§in betik durduruldu.', 16, 1);
    SET NOEXEC ON;
END
GO
CREATE DATABASE KUTUPHANE;
GO
USE KUTUPHANE;
GO
-- ===== TABLOLAR =====
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ulkeler](
	[UlkeId] [int] IDENTITY(1,1) NOT NULL,
	[UlkeAdi] [nvarchar](100) NOT NULL,
	[IkiHarfliKod] [char](2) NOT NULL,
	[UcHarfliKod] [char](3) NOT NULL,
	[TelefonKodu] [varchar](10) NOT NULL,
	[ParaBirimiKodu] [char](3) NULL,
	[ParaBirimiAdi] [nvarchar](50) NULL,
	[ParaBirimiSembolu] [nvarchar](5) NULL,
	[KitaAdi] [nvarchar](50) NULL,
	[BolgeAdi] [nvarchar](50) NULL,
	[AltBolgeAdi] [nvarchar](50) NULL,
	[Baskent] [nvarchar](100) NULL,
	[ResmiDil] [nvarchar](50) NULL,
	[Nufus] [bigint] NULL,
	[YuzOlcumuKm2] [decimal](18, 2) NULL,
	[ZamanDilimi] [nvarchar](50) NULL,
	[TarihFormati] [varchar](20) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[OlusturanKullanici] [varchar](50) NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[SiraNo] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[UlkeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Ulkeler_Kod] UNIQUE NONCLUSTERED 
(
	[IkiHarfliKod] ASC,
	[UcHarfliKod] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Sehirler](
	[SehirId] [int] IDENTITY(1,1) NOT NULL,
	[UlkeId] [int] NOT NULL,
	[SehirAdi] [nvarchar](100) NOT NULL,
	[PlakaKodu] [varchar](10) NULL,
	[TelefonAlanKodu] [varchar](10) NULL,
	[PostaKoduRegex] [varchar](100) NULL,
	[Enlem] [decimal](9, 6) NULL,
	[Boylam] [decimal](9, 6) NULL,
	[RakimMetre] [int] NULL,
	[Nufus] [int] NULL,
	[YuzOlcumuKm2] [decimal](10, 2) NULL,
	[BolgeAdi] [nvarchar](100) NULL,
	[IklimTipi] [nvarchar](50) NULL,
	[TurizmPuani] [tinyint] NULL,
	[GelismislikEndeksi] [decimal](5, 2) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[Aciklama] [nvarchar](500) NULL,
	[VeriKaynagi] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[SehirId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KutuphaneSubeleri](
	[SubeId] [int] IDENTITY(1,1) NOT NULL,
	[SehirId] [int] NOT NULL,
	[SubeAdi] [nvarchar](150) NOT NULL,
	[SubeKodu] [varchar](20) NOT NULL,
	[AdresSatiri1] [nvarchar](200) NOT NULL,
	[AdresSatiri2] [nvarchar](200) NULL,
	[PostaKodu] [varchar](15) NULL,
	[Telefon1] [varchar](20) NULL,
	[Telefon2] [varchar](20) NULL,
	[Faks] [varchar](20) NULL,
	[Eposta] [varchar](100) NULL,
	[YoneticiAdi] [nvarchar](100) NULL,
	[AcilisSaati] [time](7) NULL,
	[KapanisSaati] [time](7) NULL,
	[HaftasonuAcikMi] [bit] NULL,
	[OturmaKapasitesi] [int] NULL,
	[BilgisayarSayisi] [int] NULL,
	[Metrekare] [decimal](10, 2) NULL,
	[KatSayisi] [int] NULL,
	[AsansorVarMi] [bit] NULL,
	[OtoparkKapasitesi] [int] NULL,
	[KafeteryaVarMi] [bit] NULL,
	[KoordinatEnlem] [decimal](9, 6) NULL,
	[KoordinatBoylam] [decimal](9, 6) NULL,
	[AktifMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[SubeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_SubeKodu] UNIQUE NONCLUSTERED 
(
	[SubeKodu] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roller](
	[RolId] [int] IDENTITY(1,1) NOT NULL,
	[RolAdi] [nvarchar](50) NOT NULL,
	[RolKodu] [varchar](20) NOT NULL,
	[Aciklama] [nvarchar](255) NULL,
	[YetkiSeviyesi] [int] NULL,
	[AdminErisimi] [bit] NULL,
	[RaporlamaErisimi] [bit] NULL,
	[KullaniciYonetimi] [bit] NULL,
	[KitapYonetimi] [bit] NULL,
	[OduncVermeYetkisi] [bit] NULL,
	[ParaIslemleriYetkisi] [bit] NULL,
	[SistemAyarlariErisimi] [bit] NULL,
	[GunlukIslemLimiti] [int] NULL,
	[MaksimumIndirimOrani] [decimal](5, 2) NULL,
	[MesaiSaatleriZorunluMu] [bit] NULL,
	[UzakErisimIzni] [bit] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[RolId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_RolKodu] UNIQUE NONCLUSTERED 
(
	[RolKodu] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Personeller](
	[PersonelId] [int] IDENTITY(1,1) NOT NULL,
	[SubeId] [int] NOT NULL,
	[RolId] [int] NOT NULL,
	[Ad] [nvarchar](50) NOT NULL,
	[Soyad] [nvarchar](50) NOT NULL,
	[TCKimlikNo] [char](11) NOT NULL,
	[SicilNo] [varchar](20) NULL,
	[DogumTarihi] [date] NULL,
	[IseGirisTarihi] [date] NOT NULL,
	[IstenCikisTarihi] [date] NULL,
	[Maas] [decimal](18, 2) NULL,
	[PrimOrani] [decimal](5, 2) NULL,
	[EpostaKurumsal] [varchar](100) NULL,
	[CepTelefonu] [varchar](20) NULL,
	[EvAdresi] [nvarchar](255) NULL,
	[KanGrubu] [varchar](10) NULL,
	[Cinsiyet] [char](1) NULL,
	[MedeniHal] [nvarchar](20) NULL,
	[EgitimDurumu] [nvarchar](50) NULL,
	[AcilDurumKisi] [nvarchar](100) NULL,
	[AcilDurumTel] [varchar](20) NULL,
	[KullaniciAdi] [varchar](50) NULL,
	[SifreHash] [varchar](255) NULL,
	[AktifMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[PersonelId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Personel_KullaniciAdi] UNIQUE NONCLUSTERED 
(
	[KullaniciAdi] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Personel_TC] UNIQUE NONCLUSTERED 
(
	[TCKimlikNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Raflar](
	[RafId] [int] IDENTITY(1,1) NOT NULL,
	[SubeId] [int] NOT NULL,
	[BolumAdi] [nvarchar](50) NULL,
	[KoridorKodu] [varchar](10) NULL,
	[RafNumarasi] [varchar](10) NOT NULL,
	[KatNumarasi] [int] NULL,
	[RafTuru] [nvarchar](50) NULL,
	[KapasiteAdet] [int] NULL,
	[DoluAdet] [int] NULL,
	[DolulukOrani]  AS (case when [KapasiteAdet]>(0) then ([DoluAdet]*(100))/[KapasiteAdet] else (0) end),
	[YukseklikCm] [int] NULL,
	[GenislikCm] [int] NULL,
	[DerinlikCm] [int] NULL,
	[EngelliUygunlugu] [bit] NULL,
	[BakimTarihi] [date] NULL,
	[TemizlikTarihi] [date] NULL,
	[SorumluPersonelId] [int] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[RafId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Raf_Konum] UNIQUE NONCLUSTERED 
(
	[SubeId] ASC,
	[KoridorKodu] ASC,
	[RafNumarasi] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Yayinevleri](
	[YayineviId] [int] IDENTITY(1,1) NOT NULL,
	[SehirId] [int] NULL,
	[YayineviAdi] [nvarchar](200) NOT NULL,
	[ResmiUnvan] [nvarchar](255) NULL,
	[VergiNo] [varchar](20) NULL,
	[VergiDairesi] [nvarchar](100) NULL,
	[Adres] [nvarchar](300) NULL,
	[PostaKodu] [varchar](20) NULL,
	[Telefon] [varchar](20) NULL,
	[Eposta] [varchar](100) NULL,
	[WebSitesi] [varchar](200) NULL,
	[Faks] [varchar](20) NULL,
	[YetkiliKisi] [nvarchar](100) NULL,
	[KurulusYili] [int] NULL,
	[ISBNOnEki] [varchar](10) NULL,
	[KrediLimiti] [decimal](18, 2) NULL,
	[Bakiye] [decimal](18, 2) NULL,
	[AnlasmaBaslangicTarihi] [date] NULL,
	[AnlasmaBitisTarihi] [date] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[YayineviId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Yayinevi_VergiNo] UNIQUE NONCLUSTERED 
(
	[VergiNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Kitaplar_Yedek](
	[YedekId] [int] IDENTITY(1,1) NOT NULL,
	[KitapId] [int] NOT NULL,
	[YayineviId] [int] NOT NULL,
	[KitapAdi] [nvarchar](255) NOT NULL,
	[OrijinalAdi] [nvarchar](255) NULL,
	[AltBaslik] [nvarchar](255) NULL,
	[ISBN13] [char](13) NOT NULL,
	[ISBN10] [char](10) NULL,
	[DilKodu] [char](3) NULL,
	[BaskiYili] [int] NULL,
	[BaskiSayisi] [int] NULL,
	[SayfaSayisi] [int] NULL,
	[CiltTipi] [nvarchar](50) NULL,
	[KagitTipi] [nvarchar](50) NULL,
	[Boyutlar] [nvarchar](50) NULL,
	[AgirlikGr] [int] NULL,
	[KonuOzeti] [nvarchar](max) NULL,
	[KapakResmiUrl] [nvarchar](300) NULL,
	[DeweyKodu] [varchar](20) NULL,
	[RafKoduPrefix] [varchar](10) NULL,
	[YetiskinIcerikMi] [bit] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[GoruntulenmeSayisi] [int] NULL,
	[IslemTarihi] [datetime] NULL,
	[IslemYapanKullanici] [nvarchar](100) NULL,
	[SilinmeDurumu] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[YedekId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Kitaplar](
	[KitapId] [int] IDENTITY(1,1) NOT NULL,
	[YayineviId] [int] NOT NULL,
	[KitapAdi] [nvarchar](255) NOT NULL,
	[OrijinalAdi] [nvarchar](255) NULL,
	[AltBaslik] [nvarchar](255) NULL,
	[ISBN13] [char](13) NOT NULL,
	[ISBN10] [char](10) NULL,
	[DilKodu] [char](3) NULL,
	[BaskiYili] [int] NULL,
	[BaskiSayisi] [int] NULL,
	[SayfaSayisi] [int] NULL,
	[CiltTipi] [nvarchar](50) NULL,
	[KagitTipi] [nvarchar](50) NULL,
	[Boyutlar] [nvarchar](50) NULL,
	[AgirlikGr] [int] NULL,
	[KonuOzeti] [nvarchar](max) NULL,
	[KapakResmiUrl] [nvarchar](300) NULL,
	[DeweyKodu] [varchar](20) NULL,
	[RafKoduPrefix] [varchar](10) NULL,
	[YetiskinIcerikMi] [bit] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[GoruntulenmeSayisi] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[KitapId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Kitap_ISBN13] UNIQUE NONCLUSTERED 
(
	[ISBN13] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tedarikciler](
	[TedarikciId] [int] IDENTITY(1,1) NOT NULL,
	[FirmaAdi] [nvarchar](200) NOT NULL,
	[Sektor] [nvarchar](50) NULL,
	[VergiNo] [varchar](20) NULL,
	[IletisimKisiAd] [nvarchar](100) NULL,
	[IletisimKisiTel] [varchar](20) NULL,
	[SirketTelefonu] [varchar](20) NULL,
	[Eposta] [varchar](100) NULL,
	[Adres] [nvarchar](300) NULL,
	[SehirId] [int] NULL,
	[BankaAdi] [nvarchar](100) NULL,
	[IBAN] [varchar](50) NULL,
	[OdemeVadesiGun] [int] NULL,
	[HizmetKalitePuani] [int] NULL,
	[TeslimatHiziPuani] [int] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[Aciklama] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[TedarikciId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Envanter](
	[EnvanterId] [int] IDENTITY(1,1) NOT NULL,
	[KitapId] [int] NOT NULL,
	[SubeId] [int] NOT NULL,
	[RafId] [int] NULL,
	[Barkod] [varchar](50) NOT NULL,
	[RFIDEtiketi] [varchar](50) NULL,
	[DemirbasNo] [varchar](50) NULL,
	[TedarikciId] [int] NULL,
	[GelisTarihi] [date] NULL,
	[AlisFiyati] [decimal](18, 2) NULL,
	[Durum] [nvarchar](20) NULL,
	[Kondisyon] [nvarchar](20) NULL,
	[SadeceKutuphaneIciMi] [bit] NULL,
	[OduncVerilebilirMi] [bit] NULL,
	[ToplamOduncSayisi] [int] NULL,
	[SonIslemTarihi] [datetime] NULL,
	[SonSayimTarihi] [datetime] NULL,
	[Notlar] [nvarchar](max) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[EnvanterId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Envanter_Barkod] UNIQUE NONCLUSTERED 
(
	[Barkod] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Uyeler](
	[UyeId] [int] IDENTITY(1,1) NOT NULL,
	[SubeId] [int] NOT NULL,
	[Ad] [nvarchar](50) NOT NULL,
	[Soyad] [nvarchar](50) NOT NULL,
	[TCKimlikNo] [char](11) NOT NULL,
	[UyeNo] [varchar](20) NOT NULL,
	[Eposta] [varchar](100) NULL,
	[Telefon] [varchar](20) NULL,
	[SifreHash] [varchar](255) NULL,
	[DogumTarihi] [date] NULL,
	[Cinsiyet] [char](1) NULL,
	[Meslek] [nvarchar](50) NULL,
	[EgitimDurumu] [nvarchar](50) NULL,
	[Adres] [nvarchar](255) NULL,
	[UyelikTarihi] [datetime] NULL,
	[UyelikBitisTarihi] [datetime] NULL,
	[UyelikTipi] [nvarchar](20) NULL,
	[Durum] [nvarchar](20) NULL,
	[CezaPuani] [int] NULL,
	[Bakiye] [decimal](18, 2) NULL,
	[ToplamOduncSayisi] [int] NULL,
	[MaksimumKitapHakki] [int] NULL,
	[EmailDogrulandiMi] [bit] NULL,
	[TelefonDogrulandiMi] [bit] NULL,
	[KVKKOnayi] [bit] NULL,
	[BildirimIzni] [bit] NULL,
	[AktifMi] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[UyeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Uye_Email] UNIQUE NONCLUSTERED 
(
	[Eposta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Uye_No] UNIQUE NONCLUSTERED 
(
	[UyeNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Uye_TC] UNIQUE NONCLUSTERED 
(
	[TCKimlikNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OduncIslemleri](
	[OduncId] [int] IDENTITY(1,1) NOT NULL,
	[EnvanterId] [int] NOT NULL,
	[UyeId] [int] NOT NULL,
	[VerenPersonelId] [int] NOT NULL,
	[AlanPersonelId] [int] NULL,
	[OduncTarihi] [datetime] NULL,
	[SonTeslimTarihi] [datetime] NOT NULL,
	[IadeTarihi] [datetime] NULL,
	[IadeDurumu] [bit] NULL,
	[GecikmeGunSayisi] [int] NULL,
	[CezaVarMi] [bit] NULL,
	[UzatmaSayisi] [int] NULL,
	[MaksimumUzatmaHakki] [int] NULL,
	[TeslimKondisyonu] [nvarchar](20) NULL,
	[HasarVarMi] [bit] NULL,
	[HasarTutari] [decimal](10, 2) NULL,
	[IslemNotu] [nvarchar](255) NULL,
	[HatirlatmaGonderildiMi] [bit] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[SistemKayitTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[OduncId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CezaIslemleri](
	[CezaId] [int] IDENTITY(1,1) NOT NULL,
	[UyeId] [int] NOT NULL,
	[OduncId] [int] NULL,
	[IslemYapanPersonelId] [int] NULL,
	[CezaTipi] [nvarchar](30) NOT NULL,
	[Tutar] [decimal](18, 2) NOT NULL,
	[OdenenTutar] [decimal](18, 2) NULL,
	[KalanTutar]  AS ([Tutar]-[OdenenTutar]),
	[OdemeDurumu] [nvarchar](20) NULL,
	[OdemeTarihi] [datetime] NULL,
	[OdemeYontemi] [nvarchar](30) NULL,
	[MakbuzNo] [varchar](50) NULL,
	[Aciklama] [nvarchar](500) NULL,
	[OtomatikOlusturulduMu] [bit] NULL,
	[AfSebebi] [nvarchar](200) NULL,
	[IptalEdildiMi] [bit] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[CezaId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Etkinlikler](
	[EtkinlikId] [int] IDENTITY(1,1) NOT NULL,
	[SubeId] [int] NOT NULL,
	[SorumluPersonelId] [int] NULL,
	[EtkinlikAdi] [nvarchar](200) NOT NULL,
	[EtkinlikTuru] [nvarchar](50) NULL,
	[BaslangicZamani] [datetime] NOT NULL,
	[BitisZamani] [datetime] NOT NULL,
	[KonumSalon] [nvarchar](100) NULL,
	[Kontenjan] [int] NULL,
	[KayitliSayisi] [int] NULL,
	[YedekListesiVarMi] [bit] NULL,
	[UcretliMi] [bit] NULL,
	[Ucret] [decimal](10, 2) NULL,
	[YasSiniriAlt] [int] NULL,
	[YasSiniriUst] [int] NULL,
	[Konuklar] [nvarchar](500) NULL,
	[PosterUrl] [nvarchar](255) NULL,
	[YayinDurumu] [nvarchar](20) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[EtkinlikId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Kategoriler](
	[KategoriId] [int] IDENTITY(1,1) NOT NULL,
	[UstKategoriId] [int] NULL,
	[KategoriAdi] [nvarchar](100) NOT NULL,
	[Slug] [varchar](100) NULL,
	[Aciklama] [nvarchar](500) NULL,
	[SiraNo] [int] NULL,
	[SimgeClass] [varchar](50) NULL,
	[RenkKodu] [varchar](10) NULL,
	[RafYeriKodu] [varchar](20) NULL,
	[YasSiniri] [int] NULL,
	[MaksimumOduncGunu] [int] NULL,
	[GecikmeCezasiGunluk] [decimal](10, 2) NULL,
	[KitapSayisi] [int] NULL,
	[OneCikanMi] [bit] NULL,
	[WebteGosterilsinMi] [bit] NULL,
	[SeoTitle] [nvarchar](150) NULL,
	[SeoKeywords] [nvarchar](255) NULL,
	[SeoDescription] [nvarchar](255) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[KategoriId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Kategori_Slug] UNIQUE NONCLUSTERED 
(
	[Slug] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KitapKategorileri](
	[IliskiId] [int] IDENTITY(1,1) NOT NULL,
	[KitapId] [int] NOT NULL,
	[KategoriId] [int] NOT NULL,
	[AnaKategoriMi] [bit] NULL,
	[AlakaDuzeyi] [int] NULL,
	[EtiketleyenPersonelId] [int] NULL,
	[EtiketlemeTarihi] [datetime] NULL,
	[OnaylandiMi] [bit] NULL,
	[OnaylayanPersonelId] [int] NULL,
	[OtomatikEtiketMi] [bit] NULL,
	[AlgoritmaSkoru] [decimal](5, 4) NULL,
	[KullaniciOylari] [int] NULL,
	[GosterimSirasi] [int] NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[Aciklama] [nvarchar](255) NULL,
	[GlobalId] [uniqueidentifier] NULL,
PRIMARY KEY CLUSTERED 
(
	[IliskiId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_KitapKategori] UNIQUE NONCLUSTERED 
(
	[KitapId] ASC,
	[KategoriId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Yazarlar](
	[YazarId] [int] IDENTITY(1,1) NOT NULL,
	[UlkeId] [int] NULL,
	[Ad] [nvarchar](100) NOT NULL,
	[Soyad] [nvarchar](100) NOT NULL,
	[TakmaAd] [nvarchar](100) NULL,
	[DogumTarihi] [date] NULL,
	[OlumTarihi] [date] NULL,
	[Biyografi] [nvarchar](max) NULL,
	[WebSitesi] [varchar](200) NULL,
	[WikipediaUrl] [varchar](200) NULL,
	[GoodreadsUrl] [varchar](200) NULL,
	[FotografUrl] [nvarchar](255) NULL,
	[Cinsiyet] [char](1) NULL,
	[EdebiAkim] [nvarchar](100) NULL,
	[OdulSayisi] [int] NULL,
	[EserSayisi] [int] NULL,
	[IlkYayinYili] [int] NULL,
	[AktifMi] [bit] NULL,
	[OnayliMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[YazarId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KitapYazarlari](
	[IliskiId] [int] IDENTITY(1,1) NOT NULL,
	[KitapId] [int] NOT NULL,
	[YazarId] [int] NOT NULL,
	[KatkiTuru] [nvarchar](50) NULL,
	[AnaYazarMi] [bit] NULL,
	[Siralama] [int] NULL,
	[GosterimAdi] [nvarchar](200) NULL,
	[TelifOrani] [decimal](5, 2) NULL,
	[SozlesmeVarMi] [bit] NULL,
	[AktifMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[OlusturanKullaniciId] [int] NULL,
	[GuncellemeTarihi] [datetime] NULL,
	[GuncelleyenKullaniciId] [int] NULL,
	[OzelNotlar] [nvarchar](500) NULL,
	[VeriKaynagiSistem] [nvarchar](50) NULL,
	[OnayDurumu] [tinyint] NULL,
	[SilindiMi] [bit] NULL,
	[ArsivId] [uniqueidentifier] NULL,
PRIMARY KEY CLUSTERED 
(
	[IliskiId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_KitapYazar] UNIQUE NONCLUSTERED 
(
	[KitapId] ASC,
	[YazarId] ASC,
	[KatkiTuru] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Rezervasyonlar](
	[RezervasyonId] [int] IDENTITY(1,1) NOT NULL,
	[UyeId] [int] NOT NULL,
	[KitapId] [int] NOT NULL,
	[EnvanterId] [int] NULL,
	[SubeId] [int] NOT NULL,
	[TalepTarihi] [datetime] NULL,
	[SonGecerlilikTarihi] [datetime] NULL,
	[KitapHazirTarihi] [datetime] NULL,
	[TeslimAlinmaTarihi] [datetime] NULL,
	[Durum] [nvarchar](30) NULL,
	[SiraNumarasi] [int] NULL,
	[OncelikPuani] [int] NULL,
	[BildirimGonderildiMi] [bit] NULL,
	[BildirimTarihi] [datetime] NULL,
	[IptalNedeni] [nvarchar](100) NULL,
	[Notlar] [nvarchar](255) NULL,
	[AktifMi] [bit] NULL,
	[SilindiMi] [bit] NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[GuncellemeTarihi] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[RezervasyonId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SistemLoglari](
	[LogId] [bigint] IDENTITY(1,1) NOT NULL,
	[IslemTuru] [varchar](20) NOT NULL,
	[TabloAdi] [varchar](100) NULL,
	[KayitId] [int] NULL,
	[KullaniciTipi] [varchar](20) NULL,
	[KullaniciId] [int] NULL,
	[EskiVeriJson] [nvarchar](max) NULL,
	[YeniVeriJson] [nvarchar](max) NULL,
	[Aciklama] [nvarchar](max) NULL,
	[HataKodu] [varchar](50) NULL,
	[HataMesaji] [nvarchar](max) NULL,
	[IpAdresi] [varchar](50) NULL,
	[MacAdresi] [varchar](50) NULL,
	[UserAgent] [nvarchar](255) NULL,
	[SunucuAdi] [varchar](50) NULL,
	[SessionId] [varchar](100) NULL,
	[IslemSuresiMs] [int] NULL,
	[LogSeviyesi] [varchar](20) NULL,
	[OlusturmaTarihi] [datetime] NULL,
	[ArsivlendiMi] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[LogId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
ALTER TABLE [dbo].[Ulkeler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Ulkeler] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Ulkeler] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Ulkeler] ADD  DEFAULT ('Sistem') FOR [OlusturanKullanici]
GO
ALTER TABLE [dbo].[Ulkeler] ADD  DEFAULT ((999)) FOR [SiraNo]
GO
ALTER TABLE [dbo].[Sehirler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Sehirler] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Sehirler] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ('08:00') FOR [AcilisSaati]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ('17:00') FOR [KapanisSaati]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((0)) FOR [HaftasonuAcikMi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((0)) FOR [BilgisayarSayisi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((1)) FOR [KatSayisi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((0)) FOR [AsansorVarMi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((0)) FOR [OtoparkKapasitesi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((0)) FOR [KafeteryaVarMi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [AdminErisimi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [RaporlamaErisimi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [KullaniciYonetimi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [KitapYonetimi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [OduncVermeYetkisi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [ParaIslemleriYetkisi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [SistemAyarlariErisimi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((100)) FOR [GunlukIslemLimiti]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [MaksimumIndirimOrani]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((1)) FOR [MesaiSaatleriZorunluMu]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [UzakErisimIzni]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Roller] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Personeller] ADD  DEFAULT ((0)) FOR [PrimOrani]
GO
ALTER TABLE [dbo].[Personeller] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Personeller] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT ((50)) FOR [KapasiteAdet]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT ((0)) FOR [DoluAdet]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT ((0)) FOR [EngelliUygunlugu]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Raflar] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Yayinevleri] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Yayinevleri] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Yayinevleri] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Kitaplar_Yedek] ADD  DEFAULT (getdate()) FOR [IslemTarihi]
GO
ALTER TABLE [dbo].[Kitaplar_Yedek] ADD  DEFAULT (suser_sname()) FOR [IslemYapanKullanici]
GO
ALTER TABLE [dbo].[Kitaplar_Yedek] ADD  DEFAULT ((0)) FOR [SilinmeDurumu]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ('TUR') FOR [DilKodu]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ((1)) FOR [BaskiSayisi]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ((0)) FOR [YetiskinIcerikMi]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Kitaplar] ADD  DEFAULT ((0)) FOR [GoruntulenmeSayisi]
GO
ALTER TABLE [dbo].[Tedarikciler] ADD  DEFAULT ((30)) FOR [OdemeVadesiGun]
GO
ALTER TABLE [dbo].[Tedarikciler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Tedarikciler] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Tedarikciler] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ('Rafta') FOR [Durum]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ('Yeni') FOR [Kondisyon]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ((0)) FOR [SadeceKutuphaneIciMi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ((1)) FOR [OduncVerilebilirMi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ((0)) FOR [ToplamOduncSayisi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Envanter] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT (getdate()) FOR [UyelikTarihi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ('Standart') FOR [UyelikTipi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ('Aktif') FOR [Durum]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [CezaPuani]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [Bakiye]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [ToplamOduncSayisi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((5)) FOR [MaksimumKitapHakki]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [EmailDogrulandiMi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [TelefonDogrulandiMi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((0)) FOR [KVKKOnayi]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((1)) FOR [BildirimIzni]
GO
ALTER TABLE [dbo].[Uyeler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT (getdate()) FOR [OduncTarihi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [IadeDurumu]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [GecikmeGunSayisi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [CezaVarMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [UzatmaSayisi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((2)) FOR [MaksimumUzatmaHakki]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [HasarVarMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [HasarTutari]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [HatirlatmaGonderildiMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[OduncIslemleri] ADD  DEFAULT (getdate()) FOR [SistemKayitTarihi]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ((0)) FOR [OdenenTutar]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ('Bekliyor') FOR [OdemeDurumu]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ((1)) FOR [OtomatikOlusturulduMu]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ((0)) FOR [IptalEdildiMi]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[CezaIslemleri] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [KayitliSayisi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [YedekListesiVarMi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [UcretliMi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [Ucret]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [YasSiniriAlt]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((99)) FOR [YasSiniriUst]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ('Taslak') FOR [YayinDurumu]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Etkinlikler] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((0)) FOR [SiraNo]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ('#ffffff') FOR [RenkKodu]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((0)) FOR [YasSiniri]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((15)) FOR [MaksimumOduncGunu]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((1.00)) FOR [GecikmeCezasiGunluk]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((0)) FOR [KitapSayisi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((0)) FOR [OneCikanMi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((1)) FOR [WebteGosterilsinMi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Kategoriler] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [AnaKategoriMi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT (getdate()) FOR [EtiketlemeTarihi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [OnaylandiMi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [OtomatikEtiketMi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [KullaniciOylari]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [GosterimSirasi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[KitapKategorileri] ADD  DEFAULT (newid()) FOR [GlobalId]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT ((0)) FOR [OdulSayisi]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT ((0)) FOR [EserSayisi]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT ((0)) FOR [OnayliMi]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Yazarlar] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ('Yazar') FOR [KatkiTuru]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((1)) FOR [AnaYazarMi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((1)) FOR [Siralama]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((0)) FOR [TelifOrani]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((0)) FOR [SozlesmeVarMi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((1)) FOR [OnayDurumu]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[KitapYazarlari] ADD  DEFAULT (newid()) FOR [ArsivId]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT (getdate()) FOR [TalepTarihi]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT ('Sirada') FOR [Durum]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT ((0)) FOR [OncelikPuani]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT ((0)) FOR [BildirimGonderildiMi]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT ((1)) FOR [AktifMi]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT ((0)) FOR [SilindiMi]
GO
ALTER TABLE [dbo].[Rezervasyonlar] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[SistemLoglari] ADD  DEFAULT ('INFO') FOR [LogSeviyesi]
GO
ALTER TABLE [dbo].[SistemLoglari] ADD  DEFAULT (getdate()) FOR [OlusturmaTarihi]
GO
ALTER TABLE [dbo].[SistemLoglari] ADD  DEFAULT ((0)) FOR [ArsivlendiMi]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri]  WITH CHECK ADD  CONSTRAINT [CHK_Eposta_Format] CHECK  (([Eposta] like '%@%.%'))
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] CHECK CONSTRAINT [CHK_Eposta_Format]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri]  WITH CHECK ADD CHECK  (([OturmaKapasitesi]>=(0)))
GO
ALTER TABLE [dbo].[Roller]  WITH CHECK ADD CHECK  (([YetkiSeviyesi]>=(1) AND [YetkiSeviyesi]<=(10)))
GO
ALTER TABLE [dbo].[Personeller]  WITH CHECK ADD  CONSTRAINT [CHK_Tarih_GirisCikis] CHECK  (([IstenCikisTarihi] IS NULL OR [IstenCikisTarihi]>=[IseGirisTarihi]))
GO
ALTER TABLE [dbo].[Personeller] CHECK CONSTRAINT [CHK_Tarih_GirisCikis]
GO
ALTER TABLE [dbo].[Tedarikciler]  WITH CHECK ADD CHECK  (([HizmetKalitePuani]>=(1) AND [HizmetKalitePuani]<=(10)))
GO
ALTER TABLE [dbo].[OduncIslemleri]  WITH CHECK ADD  CONSTRAINT [CHK_Odunc_Tarih] CHECK  (([SonTeslimTarihi]>=[OduncTarihi]))
GO
ALTER TABLE [dbo].[OduncIslemleri] CHECK CONSTRAINT [CHK_Odunc_Tarih]
GO
ALTER TABLE [dbo].[Etkinlikler]  WITH CHECK ADD  CONSTRAINT [CHK_Etkinlik_Zaman] CHECK  (([BitisZamani]>[BaslangicZamani]))
GO
ALTER TABLE [dbo].[Etkinlikler] CHECK CONSTRAINT [CHK_Etkinlik_Zaman]
GO
ALTER TABLE [dbo].[KitapKategorileri]  WITH CHECK ADD CHECK  (([AlakaDuzeyi]>=(0) AND [AlakaDuzeyi]<=(100)))
GO
ALTER TABLE [dbo].[Yazarlar]  WITH CHECK ADD  CONSTRAINT [CHK_Yazar_OlumTarihi] CHECK  (([OlumTarihi] IS NULL OR [OlumTarihi]>=[DogumTarihi]))
GO
ALTER TABLE [dbo].[Yazarlar] CHECK CONSTRAINT [CHK_Yazar_OlumTarihi]
GO

-- ===== Ã–RNEK VERÄ°LER =====
SET IDENTITY_INSERT [dbo].[Ulkeler] ON 

GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (1, N'Türkiye', N'TR', N'TUR', N'+90', N'TRY', NULL, NULL, N'Asya/Avrupa', NULL, NULL, NULL, NULL, 85000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (2, N'Amerika Birleşik Devletleri', N'US', N'USA', N'+1', N'USD', NULL, NULL, N'Kuzey Amerika', NULL, NULL, NULL, NULL, 331000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (3, N'Birleşik Krallık', N'GB', N'GBR', N'+44', N'GBP', NULL, NULL, N'Avrupa', NULL, NULL, NULL, NULL, 67000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (4, N'Almanya', N'DE', N'DEU', N'+49', N'EUR', NULL, NULL, N'Avrupa', NULL, NULL, NULL, NULL, 83000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (5, N'Fransa', N'FR', N'FRA', N'+33', N'EUR', NULL, NULL, N'Avrupa', NULL, NULL, NULL, NULL, 67000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (6, N'Rusya', N'RU', N'RUS', N'+7', N'RUB', NULL, NULL, N'Asya/Avrupa', NULL, NULL, NULL, NULL, 144000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (7, N'Japonya', N'JP', N'JPN', N'+81', N'JPY', NULL, NULL, N'Asya', NULL, NULL, NULL, NULL, 126000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (8, N'İtalya', N'IT', N'ITA', N'+39', N'EUR', NULL, NULL, N'Avrupa', NULL, NULL, NULL, NULL, 60000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (9, N'İspanya', N'ES', N'ESP', N'+34', N'EUR', NULL, NULL, N'Avrupa', NULL, NULL, NULL, NULL, 47000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (10, N'Kanada', N'CA', N'CAN', N'+1', N'CAD', NULL, NULL, N'Kuzey Amerika', NULL, NULL, NULL, NULL, 38000000, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.977' AS DateTime), N'Sistem', NULL, 999)
GO
INSERT [dbo].[Ulkeler] ([UlkeId], [UlkeAdi], [IkiHarfliKod], [UcHarfliKod], [TelefonKodu], [ParaBirimiKodu], [ParaBirimiAdi], [ParaBirimiSembolu], [KitaAdi], [BolgeAdi], [AltBolgeAdi], [Baskent], [ResmiDil], [Nufus], [YuzOlcumuKm2], [ZamanDilimi], [TarihFormati], [AktifMi], [SilindiMi], [OlusturmaTarihi], [OlusturanKullanici], [GuncellemeTarihi], [SiraNo]) VALUES (11, N'Zamazorya', N'ZM', N'ZMZ', N'+99', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2026-04-21T14:55:23.093' AS DateTime), N'Sistem', NULL, 999)
GO
SET IDENTITY_INSERT [dbo].[Ulkeler] OFF
GO
SET IDENTITY_INSERT [dbo].[Yazarlar] ON 

GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (1, 1, N'Sabahattin', N'Ali', NULL, CAST(N'1907-02-25' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Toplumcu Gerçekçilik', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (2, 1, N'Orhan', N'Pamuk', NULL, CAST(N'1952-06-07' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Postmodernizm', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (3, 1, N'Yaşar', N'Kemal', NULL, CAST(N'1923-10-06' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Köy Edebiyatı', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (4, 1, N'Nazım', N'Hikmet', NULL, CAST(N'1902-01-15' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Romantik Komünist', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (5, 1, N'Ahmet Hamdi', N'Tanpınar', NULL, CAST(N'1901-06-23' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Modernizm', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (6, 2, N'Ernest', N'Hemingway', NULL, CAST(N'1899-07-21' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Kayıp Kuşak', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (7, 2, N'Isaac', N'Asimov', NULL, CAST(N'1920-01-02' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Bilim Kurgu', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (8, 3, N'J.K.', N'Rowling', NULL, CAST(N'1965-07-31' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Fantastik', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (9, 3, N'J.R.R.', N'Tolkien', NULL, CAST(N'1892-01-03' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Yüksek Fantezi', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (10, 4, N'Goethe', N'Wolfgang', NULL, CAST(N'1749-08-28' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Romantizm', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (11, 5, N'Victor', N'Hugo', NULL, CAST(N'1802-02-26' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Romantizm', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
INSERT [dbo].[Yazarlar] ([YazarId], [UlkeId], [Ad], [Soyad], [TakmaAd], [DogumTarihi], [OlumTarihi], [Biyografi], [WebSitesi], [WikipediaUrl], [GoodreadsUrl], [FotografUrl], [Cinsiyet], [EdebiAkim], [OdulSayisi], [EserSayisi], [IlkYayinYili], [AktifMi], [OnayliMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (12, 6, N'Lev', N'Tolstoy', NULL, CAST(N'1828-09-09' AS Date), NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'Realizm', 0, 0, NULL, 1, 0, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[Yazarlar] OFF
GO
SET IDENTITY_INSERT [dbo].[Sehirler] ON 

GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (1, 1, N'İstanbul', N'34', N'212', NULL, NULL, NULL, NULL, 15460000, NULL, N'Marmara', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (2, 1, N'Ankara', N'06', N'312', NULL, NULL, NULL, NULL, 5663000, NULL, N'İç Anadolu', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (3, 1, N'İzmir', N'35', N'232', NULL, NULL, NULL, NULL, 4367000, NULL, N'Ege', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (4, 1, N'Bursa', N'16', N'224', NULL, NULL, NULL, NULL, 3100000, NULL, N'Marmara', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (5, 1, N'Antalya', N'07', N'242', NULL, NULL, NULL, NULL, 2500000, NULL, N'Akdeniz', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (6, 2, N'New York', N'NY', N'212', NULL, NULL, NULL, NULL, 8400000, NULL, N'Northeast', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (7, 2, N'Los Angeles', N'CA', N'213', NULL, NULL, NULL, NULL, 3900000, NULL, N'West', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (8, 3, N'London', N'LD', N'020', NULL, NULL, NULL, NULL, 8982000, NULL, N'South East', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (9, 4, N'Berlin', N'BE', N'030', NULL, NULL, NULL, NULL, 3645000, NULL, N'Berlin', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (10, 5, N'Paris', N'75', N'01', NULL, NULL, NULL, NULL, 2161000, NULL, N'Île-de-France', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (11, 6, N'Moskova', N'OW', N'495', NULL, NULL, NULL, NULL, 11920000, NULL, N'Central', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (12, 7, N'Tokyo', N'TK', N'03', NULL, NULL, NULL, NULL, 13960000, NULL, N'Kanto', NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL, NULL, NULL)
GO
INSERT [dbo].[Sehirler] ([SehirId], [UlkeId], [SehirAdi], [PlakaKodu], [TelefonAlanKodu], [PostaKoduRegex], [Enlem], [Boylam], [RakimMetre], [Nufus], [YuzOlcumuKm2], [BolgeAdi], [IklimTipi], [TurizmPuani], [GelismislikEndeksi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [VeriKaynagi]) VALUES (13, 11, N'Zamazor Merkez', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2026-04-21T14:55:23.093' AS DateTime), NULL, NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Sehirler] OFF
GO
SET IDENTITY_INSERT [dbo].[Yayinevleri] ON 

GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (1, 1, N'Yapı Kredi Yayınları', NULL, N'1001', NULL, NULL, NULL, N'0212111', NULL, NULL, NULL, N'Ahmet Bey', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (2, 1, N'Can Yayınları', NULL, N'1002', NULL, NULL, NULL, N'0212222', NULL, NULL, NULL, N'Mehmet Bey', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (3, 1, N'İş Bankası Kültür', NULL, N'1003', NULL, NULL, NULL, N'0212333', NULL, NULL, NULL, N'Ayşe Hanım', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (4, 1, N'İthaki Yayınları', NULL, N'1004', NULL, NULL, NULL, N'0212444', NULL, NULL, NULL, N'Deniz Hanım', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (5, 1, N'Metis', NULL, N'1005', NULL, NULL, NULL, N'0212555', NULL, NULL, NULL, N'Ali Bey', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (6, 8, N'Penguin Books', NULL, N'2001', NULL, NULL, NULL, N'+442000', NULL, NULL, NULL, N'John Smith', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (7, 8, N'HarperCollins', NULL, N'2002', NULL, NULL, NULL, N'+442001', NULL, NULL, NULL, N'Jane Doe', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
INSERT [dbo].[Yayinevleri] ([YayineviId], [SehirId], [YayineviAdi], [ResmiUnvan], [VergiNo], [VergiDairesi], [Adres], [PostaKodu], [Telefon], [Eposta], [WebSitesi], [Faks], [YetkiliKisi], [KurulusYili], [ISBNOnEki], [KrediLimiti], [Bakiye], [AnlasmaBaslangicTarihi], [AnlasmaBitisTarihi], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (8, 2, N'Oxford Press', NULL, N'2003', NULL, NULL, NULL, N'+121200', NULL, NULL, NULL, N'Academic Team', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Yayinevleri] OFF
GO
SET IDENTITY_INSERT [dbo].[Kitaplar] ON 

GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (1, 1, N'Kürk Mantolu Madonna', NULL, NULL, N'9789753638021', NULL, N'TUR', 1943, 1, 160, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (2, 1, N'Kuyucaklı Yusuf', NULL, NULL, N'9789753638022', NULL, N'TUR', 1937, 1, 220, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (3, 2, N'Masumiyet Müzesi', NULL, NULL, N'9789750506091', NULL, N'TUR', 2008, 1, 592, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (4, 3, N'İnce Memed 1', NULL, NULL, N'9789750807081', NULL, N'TUR', 1955, 1, 436, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (5, 1, N'Saatleri Ayarlama Enstitüsü', NULL, NULL, N'9789750802941', NULL, N'TUR', 1961, 1, 382, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (6, 4, N'Ben Robot', NULL, NULL, N'9789756902001', NULL, N'TUR', 1950, 1, 250, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (7, 4, N'Vakıf', NULL, NULL, N'9789756902002', NULL, N'TUR', 1951, 1, 280, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (8, 1, N'Harry Potter ve Felsefe Taşı', NULL, NULL, N'9789750802951', NULL, N'TUR', 1997, 1, 276, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (9, 5, N'Yüzüklerin Efendisi', NULL, NULL, N'9789753420001', NULL, N'TUR', 1954, 1, 1020, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (10, 3, N'Sefiller', NULL, NULL, N'9789944880001', NULL, N'TUR', 1862, 1, 1400, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (11, 3, N'Savaş ve Barış', NULL, NULL, N'9789944880002', NULL, N'TUR', 1869, 1, 1225, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (12, 2, N'Yaşlı Adam ve Deniz', NULL, NULL, N'9789750000001', NULL, N'TUR', 1952, 1, 127, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (13, 6, N'1984', NULL, NULL, N'9780141036141', NULL, N'ENG', 1949, 1, 328, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (14, 6, N'Animal Farm', NULL, NULL, N'9780141036131', NULL, N'ENG', 1945, 1, 112, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (15, 3, N'Memleketimden İnsan Manzaraları', NULL, NULL, N'9789750800001', NULL, N'TUR', 1966, 1, 550, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, 0)
GO
INSERT [dbo].[Kitaplar] ([KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi]) VALUES (16, 1, N'Trigger Deneme Kitabı', NULL, NULL, N'9780000000001', NULL, N'TUR', 2030, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, CAST(N'2026-04-21T14:57:32.740' AS DateTime), NULL, 0)
GO
SET IDENTITY_INSERT [dbo].[Kitaplar] OFF
GO
SET IDENTITY_INSERT [dbo].[KitapYazarlari] ON 

GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (1, 1, 1, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'237a7b73-afc8-4d4d-8668-1064f6021ab1')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (2, 2, 1, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'8889830e-a974-4d4a-8c7e-91dad9eec1e9')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (3, 3, 2, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'd14d9aec-edc2-46f2-afed-e06858a2fcef')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (4, 4, 3, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'257196d0-cd64-46f8-a119-7e6bbe248317')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (5, 5, 5, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'9c85ebc4-492b-492a-8e1d-22d03c68dd4a')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (6, 6, 7, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'539ff988-f6bb-4889-99ff-2d36132b29b6')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (7, 7, 7, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'1cdd1a91-caf1-4ecf-80eb-4a9eb16d9065')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (8, 8, 8, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'ec98ffbf-91df-4af5-b0e1-d37c02f507c0')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (9, 9, 9, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'608048e7-a99c-4855-a5f2-025f618b412e')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (10, 10, 11, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'b8fff01b-26ca-444c-bff7-ddba9aabffb7')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (11, 11, 12, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'72e25ee8-2da9-44a6-ad97-d514418b8542')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (12, 12, 6, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'a15f5dba-4571-400f-a8d9-23f7f41a0a99')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (13, 13, 1, N'Cevirmen', 0, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'a2605534-7f60-48c3-9593-3300b191a02c')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (14, 14, 1, N'Cevirmen', 0, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'7117a636-5a4c-4193-add2-8bde4dc427f6')
GO
INSERT [dbo].[KitapYazarlari] ([IliskiId], [KitapId], [YazarId], [KatkiTuru], [AnaYazarMi], [Siralama], [GosterimAdi], [TelifOrani], [SozlesmeVarMi], [AktifMi], [OlusturmaTarihi], [OlusturanKullaniciId], [GuncellemeTarihi], [GuncelleyenKullaniciId], [OzelNotlar], [VeriKaynagiSistem], [OnayDurumu], [SilindiMi], [ArsivId]) VALUES (15, 15, 4, N'Yazar', 1, 1, NULL, CAST(0.00 AS Decimal(5, 2)), 0, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, NULL, NULL, 1, 0, N'208a6d26-88c7-4881-93bb-6d735020422e')
GO
SET IDENTITY_INSERT [dbo].[KitapYazarlari] OFF
GO
SET IDENTITY_INSERT [dbo].[Tedarikciler] ON 

GO
INSERT [dbo].[Tedarikciler] ([TedarikciId], [FirmaAdi], [Sektor], [VergiNo], [IletisimKisiAd], [IletisimKisiTel], [SirketTelefonu], [Eposta], [Adres], [SehirId], [BankaAdi], [IBAN], [OdemeVadesiGun], [HizmetKalitePuani], [TeslimatHiziPuani], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama]) VALUES (1, N'Ana Dağıtım A.Ş.', N'Kitap', N'9001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'TR001', 30, 9, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[Tedarikciler] ([TedarikciId], [FirmaAdi], [Sektor], [VergiNo], [IletisimKisiAd], [IletisimKisiTel], [SirketTelefonu], [Eposta], [Adres], [SehirId], [BankaAdi], [IBAN], [OdemeVadesiGun], [HizmetKalitePuani], [TeslimatHiziPuani], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama]) VALUES (2, N'Kırtasiye Dünyası', N'Kırtasiye', N'9002', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'TR002', 30, 8, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[Tedarikciler] ([TedarikciId], [FirmaAdi], [Sektor], [VergiNo], [IletisimKisiAd], [IletisimKisiTel], [SirketTelefonu], [Eposta], [Adres], [SehirId], [BankaAdi], [IBAN], [OdemeVadesiGun], [HizmetKalitePuani], [TeslimatHiziPuani], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama]) VALUES (3, N'Teknoloji Market', N'Bilişim', N'9003', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'TR003', 30, 7, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[Tedarikciler] ([TedarikciId], [FirmaAdi], [Sektor], [VergiNo], [IletisimKisiAd], [IletisimKisiTel], [SirketTelefonu], [Eposta], [Adres], [SehirId], [BankaAdi], [IBAN], [OdemeVadesiGun], [HizmetKalitePuani], [TeslimatHiziPuani], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama]) VALUES (4, N'Global Books Ltd', N'İthal Kitap', N'9004', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'GB001', 30, 10, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, NULL)
GO
INSERT [dbo].[Tedarikciler] ([TedarikciId], [FirmaAdi], [Sektor], [VergiNo], [IletisimKisiAd], [IletisimKisiTel], [SirketTelefonu], [Eposta], [Adres], [SehirId], [BankaAdi], [IBAN], [OdemeVadesiGun], [HizmetKalitePuani], [TeslimatHiziPuani], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama]) VALUES (5, N'Ofis Mobilya', N'Mobilya', N'9005', NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'TR005', 30, 8, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.987' AS DateTime), NULL, NULL)
GO
SET IDENTITY_INSERT [dbo].[Tedarikciler] OFF
GO
SET IDENTITY_INSERT [dbo].[KutuphaneSubeleri] ON 

GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (1, 1, N'Merkez Kütüphane', N'34-MER-01', N'İstiklal Cad. No:10 Beyoğlu', NULL, NULL, N'02125551001', NULL, NULL, N'merkez@lib.com', N'Ahmet Yılmaz', CAST(N'08:00:00' AS Time), CAST(N'22:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (2, 1, N'Kadıköy Şubesi', N'34-KAD-01', N'Bahariye Cad. No:5', NULL, NULL, N'02165551002', NULL, NULL, N'kadikoy@lib.com', N'Selin Demir', CAST(N'09:00:00' AS Time), CAST(N'20:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (3, 2, N'Milli Arşiv Şubesi', N'06-MIL-01', N'Bahçelievler 7. Cad', NULL, NULL, N'03125552001', NULL, NULL, N'ankara@lib.com', N'Mehmet Öz', CAST(N'08:30:00' AS Time), CAST(N'17:30:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (4, 3, N'Alsancak Şubesi', N'35-ALS-01', N'Kıbrıs Şehitleri No:20', NULL, NULL, N'02325553001', NULL, NULL, N'alsancak@lib.com', N'Canan Ege', CAST(N'09:00:00' AS Time), CAST(N'21:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (5, 4, N'Nilüfer Şubesi', N'16-NIL-01', N'FSM Bulvarı', NULL, NULL, N'02245554001', NULL, NULL, N'bursa@lib.com', N'Okan Bursa', CAST(N'09:00:00' AS Time), CAST(N'19:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (6, 5, N'Konyaaltı Şubesi', N'07-KON-01', N'Atatürk Bulvarı', NULL, NULL, N'02425555001', NULL, NULL, N'antalya@lib.com', N'Deniz Ak', CAST(N'10:00:00' AS Time), CAST(N'20:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (7, 8, N'London Branch', N'GB-LDN-01', N'Baker Street 221B', NULL, NULL, N'+442079991', NULL, NULL, N'london@lib.com', N'John Watson', CAST(N'09:00:00' AS Time), CAST(N'18:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (8, 9, N'Berlin Zweigstelle', N'DE-BER-01', N'Alexanderplatz 1', NULL, NULL, N'+49309991', NULL, NULL, N'berlin@lib.com', N'Hans Zimmer', CAST(N'10:00:00' AS Time), CAST(N'18:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[KutuphaneSubeleri] ([SubeId], [SehirId], [SubeAdi], [SubeKodu], [AdresSatiri1], [AdresSatiri2], [PostaKodu], [Telefon1], [Telefon2], [Faks], [Eposta], [YoneticiAdi], [AcilisSaati], [KapanisSaati], [HaftasonuAcikMi], [OturmaKapasitesi], [BilgisayarSayisi], [Metrekare], [KatSayisi], [AsansorVarMi], [OtoparkKapasitesi], [KafeteryaVarMi], [KoordinatEnlem], [KoordinatBoylam], [AktifMi], [OlusturmaTarihi]) VALUES (9, 13, N'Zamazor Ana Kütüphanesi', N'SUBE-ZMZ-01', N'Merkez Meydanı', NULL, NULL, NULL, NULL, NULL, N'info@zamazor.com', NULL, CAST(N'08:00:00' AS Time), CAST(N'17:00:00' AS Time), 0, NULL, 0, NULL, 1, 0, 0, 0, NULL, NULL, 1, CAST(N'2026-04-21T14:55:23.093' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[KutuphaneSubeleri] OFF
GO
SET IDENTITY_INSERT [dbo].[Roller] ON 

GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (1, N'Süper Admin', N'SUPER_ADMIN', NULL, 10, 1, 0, 0, 0, 0, 0, 0, 1000, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (2, N'Şube Müdürü', N'BRANCH_MGR', NULL, 8, 1, 0, 0, 0, 0, 0, 0, 500, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (3, N'Kıdemli Kütüphaneci', N'SENIOR_LIB', NULL, 6, 0, 0, 0, 0, 0, 0, 0, 200, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (4, N'Kütüphaneci', N'LIBRARIAN', NULL, 4, 0, 0, 0, 0, 0, 0, 0, 100, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (5, N'Stajyer', N'INTERN', NULL, 2, 0, 0, 0, 0, 0, 0, 0, 20, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
INSERT [dbo].[Roller] ([RolId], [RolAdi], [RolKodu], [Aciklama], [YetkiSeviyesi], [AdminErisimi], [RaporlamaErisimi], [KullaniciYonetimi], [KitapYonetimi], [OduncVermeYetkisi], [ParaIslemleriYetkisi], [SistemAyarlariErisimi], [GunlukIslemLimiti], [MaksimumIndirimOrani], [MesaiSaatleriZorunluMu], [UzakErisimIzni], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (6, N'Teknik Destek', N'TECH_SUP', NULL, 5, 0, 0, 0, 0, 0, 0, 0, 50, CAST(0.00 AS Decimal(5, 2)), 1, 0, 1, 0, CAST(N'2025-12-06T14:55:02.980' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[Roller] OFF
GO
SET IDENTITY_INSERT [dbo].[Personeller] ON 

GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (1, 1, 1, N'Murat', N'Yıldız', N'11111111110', NULL, NULL, CAST(N'2015-01-01' AS Date), NULL, CAST(55000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'murat.y@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'admin.murat', N'hash123', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (2, 1, 2, N'Ayşe', N'Kaya', N'11111111111', NULL, NULL, CAST(N'2016-05-15' AS Date), NULL, CAST(42000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'ayse.k@lib.com', NULL, NULL, NULL, N'K', NULL, NULL, NULL, NULL, N'ayse.mudur', N'hash124', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (3, 1, 3, N'Kemal', N'Sunal', N'11111111112', NULL, NULL, CAST(N'2018-03-10' AS Date), NULL, CAST(32000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'kemal.s@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'kemal.lib', N'hash125', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (4, 2, 2, N'Fatma', N'Girik', N'11111111113', NULL, NULL, CAST(N'2017-09-01' AS Date), NULL, CAST(41000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'fatma.g@lib.com', NULL, NULL, NULL, N'K', NULL, NULL, NULL, NULL, N'fatma.mudur', N'hash126', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (5, 2, 4, N'Tarık', N'Akan', N'11111111114', NULL, NULL, CAST(N'2020-01-20' AS Date), NULL, CAST(28000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'tarik.a@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'tarik.lib', N'hash127', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (6, 3, 2, N'Haluk', N'Bilginer', N'11111111115', NULL, NULL, CAST(N'2019-11-11' AS Date), NULL, CAST(43000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'haluk.b@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'haluk.mudur', N'hash128', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (7, 3, 5, N'Zerrin', N'Tekindor', N'11111111116', NULL, NULL, CAST(N'2023-06-01' AS Date), NULL, CAST(17002.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'zerrin.t@lib.com', NULL, NULL, NULL, N'K', NULL, NULL, NULL, NULL, N'zerrin.staj', N'hash129', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (8, 4, 2, N'Cem', N'Yılmaz', N'11111111117', NULL, NULL, CAST(N'2018-08-08' AS Date), NULL, CAST(40000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'cem.y@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'cem.mudur', N'hash130', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (9, 5, 4, N'Şener', N'Şen', N'11111111118', NULL, NULL, CAST(N'2021-02-28' AS Date), NULL, CAST(29000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'sener.s@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'sener.lib', N'hash131', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (10, 6, 4, N'Adile', N'Naşit', N'11111111119', NULL, NULL, CAST(N'2022-04-23' AS Date), NULL, CAST(29000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'adile.n@lib.com', NULL, NULL, NULL, N'K', NULL, NULL, NULL, NULL, N'adile.lib', N'hash132', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (11, 7, 3, N'Sherlock', N'Holmes', N'99999999991', NULL, NULL, CAST(N'2019-01-01' AS Date), NULL, CAST(35000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'sherlock@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'sherlock', N'hash133', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
INSERT [dbo].[Personeller] ([PersonelId], [SubeId], [RolId], [Ad], [Soyad], [TCKimlikNo], [SicilNo], [DogumTarihi], [IseGirisTarihi], [IstenCikisTarihi], [Maas], [PrimOrani], [EpostaKurumsal], [CepTelefonu], [EvAdresi], [KanGrubu], [Cinsiyet], [MedeniHal], [EgitimDurumu], [AcilDurumKisi], [AcilDurumTel], [KullaniciAdi], [SifreHash], [AktifMi], [OlusturmaTarihi]) VALUES (12, 8, 3, N'Hercule', N'Poirot', N'99999999992', NULL, NULL, CAST(N'2019-02-01' AS Date), NULL, CAST(35000.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(5, 2)), N'poirot@lib.com', NULL, NULL, NULL, N'E', NULL, NULL, NULL, NULL, N'poirot', N'hash134', 1, CAST(N'2025-12-06T14:55:02.980' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Personeller] OFF
GO
SET IDENTITY_INSERT [dbo].[Raflar] ON 

GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (1, 1, N'Türk Edebiyatı', N'A', N'R01', NULL, N'Ahşap', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (2, 1, N'Dünya Klasikleri', N'B', N'R02', NULL, N'Ahşap', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (3, 1, N'Bilim', N'C', N'R03', NULL, N'Metal', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (4, 2, N'Roman', N'A', N'R01', NULL, N'Ahşap', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (5, 2, N'Tarih', N'B', N'R02', NULL, N'Ahşap', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (6, 3, N'Edebiyat', N'A', N'R01', NULL, N'Ahşap', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (7, 3, N'Çocuk', N'C', N'R02', NULL, N'Renkli', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (8, 4, N'Genel', N'A', N'R01', NULL, N'Metal', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (9, 5, N'Genel', N'A', N'R01', NULL, N'Metal', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (10, 7, N'English Lit', N'E', N'E01', NULL, N'Oak', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (11, 8, N'Deutsche Lit', N'D', N'D01', NULL, N'Steel', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Raflar] ([RafId], [SubeId], [BolumAdi], [KoridorKodu], [RafNumarasi], [KatNumarasi], [RafTuru], [KapasiteAdet], [DoluAdet], [YukseklikCm], [GenislikCm], [DerinlikCm], [EngelliUygunlugu], [BakimTarihi], [TemizlikTarihi], [SorumluPersonelId], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (12, 1, N'Referans', N'Z', N'R99', NULL, N'Cam', 50, 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Raflar] OFF
GO
SET IDENTITY_INSERT [dbo].[Envanter] ON 

GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (1, 1, 1, 1, N'BRK001', NULL, NULL, NULL, NULL, CAST(50.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (2, 1, 1, 1, N'BRK002', NULL, NULL, NULL, NULL, CAST(50.00 AS Decimal(18, 2)), N'Oduncte', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (3, 1, 2, 4, N'BRK003', NULL, NULL, NULL, NULL, CAST(50.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (4, 2, 1, 1, N'BRK004', NULL, NULL, NULL, NULL, CAST(45.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (5, 3, 1, 1, N'BRK005', NULL, NULL, NULL, NULL, CAST(120.00 AS Decimal(18, 2)), N'Oduncte', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (6, 4, 2, 4, N'BRK006', NULL, NULL, NULL, NULL, CAST(80.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (7, 5, 3, 6, N'BRK007', NULL, NULL, NULL, NULL, CAST(60.00 AS Decimal(18, 2)), N'Kayip', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (8, 6, 1, 3, N'BRK008', NULL, NULL, NULL, NULL, CAST(70.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (9, 8, 3, 7, N'BRK009', NULL, NULL, NULL, NULL, CAST(90.00 AS Decimal(18, 2)), N'Oduncte', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (10, 9, 1, 2, N'BRK010', NULL, NULL, NULL, NULL, CAST(150.00 AS Decimal(18, 2)), N'Bakimda', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (11, 10, 2, 5, N'BRK011', NULL, NULL, NULL, NULL, CAST(200.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (12, 13, 7, 10, N'BRK012', NULL, NULL, NULL, NULL, CAST(15.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (13, 13, 1, 2, N'BRK013', NULL, NULL, NULL, NULL, CAST(100.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (14, 15, 1, 1, N'BRK014', NULL, NULL, NULL, NULL, CAST(85.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[Envanter] ([EnvanterId], [KitapId], [SubeId], [RafId], [Barkod], [RFIDEtiketi], [DemirbasNo], [TedarikciId], [GelisTarihi], [AlisFiyati], [Durum], [Kondisyon], [SadeceKutuphaneIciMi], [OduncVerilebilirMi], [ToplamOduncSayisi], [SonIslemTarihi], [SonSayimTarihi], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (15, 11, 4, 8, N'BRK015', NULL, NULL, NULL, NULL, CAST(180.00 AS Decimal(18, 2)), N'Rafta', N'Yeni', 0, 1, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Envanter] OFF
GO
SET IDENTITY_INSERT [dbo].[Uyeler] ON 

GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (1, 1, N'Beren', N'Saat', N'22222222201', N'U001', N'guncellendi@kutuphane.com', N'5559998877', NULL, NULL, NULL, NULL, NULL, N'Test Adresi', CAST(N'2025-12-06T14:55:02.983' AS DateTime), CAST(N'2026-04-21T14:39:23.757' AS DateTime), N'Standart', N'Pasif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 0)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (2, 1, N'Kıvanç', N'Tatlıtuğ', N'22222222202', N'U002', N'kivanc@mail.com', N'5550002', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Akademik', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (3, 2, N'Kenan', N'İmirzalıoğlu', N'22222222203', N'U003', N'kenan@mail.com', N'5550003', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Standart', N'Cezali', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (4, 2, N'Cansu', N'Dere', N'22222222204', N'U004', N'cansu@mail.com', N'5550004', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Ogrenci', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (5, 3, N'Tuncel', N'Kurtiz', N'22222222205', N'U005', N'tuncel@mail.com', N'5550005', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Emekli', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (6, 3, N'Müslüm', N'Gürses', N'22222222206', N'U006', N'muslum@mail.com', N'5550006', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Standart', N'Pasif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (7, 4, N'Sezen', N'Aksu', N'22222222207', N'U007', N'sezen@mail.com', N'5550007', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Sanatci', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (8, 5, N'Tarkan', N'Tevetoğlu', N'22222222208', N'U008', N'tarkan@mail.com', N'5550008', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Standart', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (9, 1, N'Barış', N'Manço', N'22222222209', N'U009', N'baris@mail.com', N'5550009', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Akademik', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (10, 2, N'Cem', N'Karaca', N'22222222210', N'U010', N'cemk@mail.com', N'5550010', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Standart', N'Cezali', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (11, 6, N'Ajda', N'Pekkan', N'22222222211', N'U011', N'ajda@mail.com', N'5550011', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Ogrenci', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (12, 7, N'Harry', N'Potter', N'33333333301', N'U012', N'harry@mail.com', N'4440001', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Ogrenci', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (13, 7, N'Hermione', N'Granger', N'33333333302', N'U013', N'hermione@mail.com', N'4440002', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'Ogrenci', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (14, 8, N'Tony', N'Stark', N'44444444401', N'U014', N'tony@mail.com', N'1110001', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'VIP', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (15, 8, N'Bruce', N'Wayne', N'44444444402', N'U015', N'bruce@mail.com', N'1110002', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2025-12-06T14:55:02.983' AS DateTime), NULL, N'VIP', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
INSERT [dbo].[Uyeler] ([UyeId], [SubeId], [Ad], [Soyad], [TCKimlikNo], [UyeNo], [Eposta], [Telefon], [SifreHash], [DogumTarihi], [Cinsiyet], [Meslek], [EgitimDurumu], [Adres], [UyelikTarihi], [UyelikBitisTarihi], [UyelikTipi], [Durum], [CezaPuani], [Bakiye], [ToplamOduncSayisi], [MaksimumKitapHakki], [EmailDogrulandiMi], [TelefonDogrulandiMi], [KVKKOnayi], [BildirimIzni], [AktifMi]) VALUES (16, 1, N'Test', N'Kullanici', N'12345678901', N'TEST-001', N'test@kutuphane.com', N'5551234567', NULL, NULL, NULL, NULL, NULL, NULL, CAST(N'2026-04-21T14:33:46.880' AS DateTime), NULL, N'Standart', N'Aktif', 0, CAST(0.00 AS Decimal(18, 2)), 0, 5, 0, 0, 0, 1, 1)
GO
SET IDENTITY_INSERT [dbo].[Uyeler] OFF
GO
SET IDENTITY_INSERT [dbo].[Rezervasyonlar] ON 

GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (1, 1, 2, NULL, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Sirada', 1, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (2, 2, 2, NULL, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Sirada', 2, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (3, 12, 10, NULL, 2, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Bekliyor', 1, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (4, 13, 8, NULL, 3, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Hazir', 0, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (5, 4, 9, NULL, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Iptal', 0, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (6, 5, 1, NULL, 1, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Tamamlandi', 0, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (7, 6, 5, NULL, 3, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'ZamanAsimi', 0, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (8, 14, 13, NULL, 7, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Sirada', 1, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (9, 15, 13, NULL, 7, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Sirada', 2, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[Rezervasyonlar] ([RezervasyonId], [UyeId], [KitapId], [EnvanterId], [SubeId], [TalepTarihi], [SonGecerlilikTarihi], [KitapHazirTarihi], [TeslimAlinmaTarihi], [Durum], [SiraNumarasi], [OncelikPuani], [BildirimGonderildiMi], [BildirimTarihi], [IptalNedeni], [Notlar], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (10, 7, 11, NULL, 4, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, NULL, N'Sirada', 1, 0, 0, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[Rezervasyonlar] OFF
GO
SET IDENTITY_INSERT [dbo].[Kategoriler] ON 

GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (1, NULL, N'Edebiyat', N'edebiyat', NULL, 0, NULL, N'#ffffff', N'A', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (2, NULL, N'Bilim', N'bilim', NULL, 0, NULL, N'#ffffff', N'B', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (3, NULL, N'Tarih', N'tarih', NULL, 0, NULL, N'#ffffff', N'C', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (4, NULL, N'Sanat', N'sanat', NULL, 0, NULL, N'#ffffff', N'D', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (5, 1, N'Roman', N'roman', NULL, 0, NULL, N'#ffffff', N'A1', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (6, 1, N'Şiir', N'siir', NULL, 0, NULL, N'#ffffff', N'A2', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (7, 2, N'Fizik', N'fizik', NULL, 0, NULL, N'#ffffff', N'B1', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (8, 2, N'Bilgisayar', N'bilgisayar', NULL, 0, NULL, N'#ffffff', N'B2', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (9, 3, N'Dünya Tarihi', N'dunya-tarihi', NULL, 0, NULL, N'#ffffff', N'C1', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
INSERT [dbo].[Kategoriler] ([KategoriId], [UstKategoriId], [KategoriAdi], [Slug], [Aciklama], [SiraNo], [SimgeClass], [RenkKodu], [RafYeriKodu], [YasSiniri], [MaksimumOduncGunu], [GecikmeCezasiGunluk], [KitapSayisi], [OneCikanMi], [WebteGosterilsinMi], [SeoTitle], [SeoKeywords], [SeoDescription], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (10, 5, N'Bilim Kurgu', N'bilim-kurgu', NULL, 0, NULL, N'#ffffff', N'A1-BK', 0, 15, CAST(1.00 AS Decimal(10, 2)), 0, 0, 1, NULL, NULL, NULL, 1, 0, CAST(N'2025-12-06T14:55:02.983' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Kategoriler] OFF
GO
SET IDENTITY_INSERT [dbo].[KitapKategorileri] ON 

GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (1, 1, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'10ffcb12-5a1f-41ff-ad3b-741500272409')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (2, 2, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'31c07aac-414c-4083-b25a-714083385cd7')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (3, 3, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'02a5794d-3a14-4c78-90f4-e73ea6231533')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (4, 4, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'ccf4ba26-14ad-4f03-8f39-ddcbaf5ebb7a')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (5, 5, 5, 1, 95, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'2e36fbb9-fe2f-4974-a2f5-e669f77726a1')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (6, 6, 10, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'70cd2be4-a228-46a3-aa40-4a895e89c21e')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (7, 7, 10, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'b95e924a-c13d-4bb8-85c2-ce8f545e3e58')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (8, 8, 5, 1, 90, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'cc8f0c2b-3af5-48d0-afa2-2e0b0ce8d687')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (9, 8, 10, 0, 70, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'fcaf055f-172b-4e30-8bdf-f42e6d01186f')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (10, 9, 5, 1, 90, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'bccca703-52c2-4cd4-a287-6540c41a6e50')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (11, 10, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'14f333ee-9bad-4af2-894a-aa5f5e0f819c')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (12, 10, 3, 0, 50, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'bd566572-4221-41eb-a971-8ee70492c0b3')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (13, 11, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'8b621c90-3118-4425-83c0-c51d2f218a74')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (14, 12, 5, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'24ae1a89-b410-45b3-b895-455f30491340')
GO
INSERT [dbo].[KitapKategorileri] ([IliskiId], [KitapId], [KategoriId], [AnaKategoriMi], [AlakaDuzeyi], [EtiketleyenPersonelId], [EtiketlemeTarihi], [OnaylandiMi], [OnaylayanPersonelId], [OtomatikEtiketMi], [AlgoritmaSkoru], [KullaniciOylari], [GosterimSirasi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [Aciklama], [GlobalId]) VALUES (15, 15, 6, 1, 100, NULL, CAST(N'2025-12-06T14:55:02.990' AS DateTime), 0, NULL, 0, NULL, 0, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL, NULL, N'a999d2eb-6566-4c17-a937-88cf95e1382a')
GO
SET IDENTITY_INSERT [dbo].[KitapKategorileri] OFF
GO
SET IDENTITY_INSERT [dbo].[Etkinlikler] ON 

GO
INSERT [dbo].[Etkinlikler] ([EtkinlikId], [SubeId], [SorumluPersonelId], [EtkinlikAdi], [EtkinlikTuru], [BaslangicZamani], [BitisZamani], [KonumSalon], [Kontenjan], [KayitliSayisi], [YedekListesiVarMi], [UcretliMi], [Ucret], [YasSiniriAlt], [YasSiniriUst], [Konuklar], [PosterUrl], [YayinDurumu], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (1, 1, 2, N'Yazar Buluşması: Orhan Pamuk', NULL, CAST(N'2025-10-15T14:00:00.000' AS DateTime), CAST(N'2025-10-15T17:00:00.000' AS DateTime), NULL, 100, 0, 0, 0, CAST(0.00 AS Decimal(10, 2)), 0, 99, NULL, NULL, N'Taslak', 1, 0, CAST(N'2025-12-06T14:55:02.993' AS DateTime))
GO
INSERT [dbo].[Etkinlikler] ([EtkinlikId], [SubeId], [SorumluPersonelId], [EtkinlikAdi], [EtkinlikTuru], [BaslangicZamani], [BitisZamani], [KonumSalon], [Kontenjan], [KayitliSayisi], [YedekListesiVarMi], [UcretliMi], [Ucret], [YasSiniriAlt], [YasSiniriUst], [Konuklar], [PosterUrl], [YayinDurumu], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (2, 1, 3, N'Çocuk Okuma Saati', NULL, CAST(N'2025-06-01T10:00:00.000' AS DateTime), CAST(N'2025-06-01T12:00:00.000' AS DateTime), NULL, 20, 0, 0, 0, CAST(0.00 AS Decimal(10, 2)), 0, 99, NULL, NULL, N'Taslak', 1, 0, CAST(N'2025-12-06T14:55:02.993' AS DateTime))
GO
INSERT [dbo].[Etkinlikler] ([EtkinlikId], [SubeId], [SorumluPersonelId], [EtkinlikAdi], [EtkinlikTuru], [BaslangicZamani], [BitisZamani], [KonumSalon], [Kontenjan], [KayitliSayisi], [YedekListesiVarMi], [UcretliMi], [Ucret], [YasSiniriAlt], [YasSiniriUst], [Konuklar], [PosterUrl], [YayinDurumu], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (3, 2, 4, N'Tarih Semineri', NULL, CAST(N'2025-07-20T13:00:00.000' AS DateTime), CAST(N'2025-07-20T15:00:00.000' AS DateTime), NULL, 50, 0, 0, 0, CAST(0.00 AS Decimal(10, 2)), 0, 99, NULL, NULL, N'Taslak', 1, 0, CAST(N'2025-12-06T14:55:02.993' AS DateTime))
GO
INSERT [dbo].[Etkinlikler] ([EtkinlikId], [SubeId], [SorumluPersonelId], [EtkinlikAdi], [EtkinlikTuru], [BaslangicZamani], [BitisZamani], [KonumSalon], [Kontenjan], [KayitliSayisi], [YedekListesiVarMi], [UcretliMi], [Ucret], [YasSiniriAlt], [YasSiniriUst], [Konuklar], [PosterUrl], [YayinDurumu], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (4, 3, 6, N'Şiir Dinletisi', NULL, CAST(N'2025-05-30T20:00:00.000' AS DateTime), CAST(N'2025-05-30T22:00:00.000' AS DateTime), NULL, 40, 0, 0, 0, CAST(0.00 AS Decimal(10, 2)), 0, 99, NULL, NULL, N'Taslak', 1, 0, CAST(N'2025-12-06T14:55:02.993' AS DateTime))
GO
INSERT [dbo].[Etkinlikler] ([EtkinlikId], [SubeId], [SorumluPersonelId], [EtkinlikAdi], [EtkinlikTuru], [BaslangicZamani], [BitisZamani], [KonumSalon], [Kontenjan], [KayitliSayisi], [YedekListesiVarMi], [UcretliMi], [Ucret], [YasSiniriAlt], [YasSiniriUst], [Konuklar], [PosterUrl], [YayinDurumu], [AktifMi], [SilindiMi], [OlusturmaTarihi]) VALUES (5, 8, 11, N'Detective Workshop', NULL, CAST(N'2025-08-15T10:00:00.000' AS DateTime), CAST(N'2025-08-15T16:00:00.000' AS DateTime), NULL, 30, 0, 0, 0, CAST(0.00 AS Decimal(10, 2)), 0, 99, NULL, NULL, N'Taslak', 1, 0, CAST(N'2025-12-06T14:55:02.993' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Etkinlikler] OFF
GO
SET IDENTITY_INSERT [dbo].[OduncIslemleri] ON 

GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (1, 2, 1, 2, NULL, CAST(N'2025-12-01T14:55:02.990' AS DateTime), CAST(N'2025-12-16T14:55:02.990' AS DateTime), NULL, 0, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (2, 5, 2, 2, NULL, CAST(N'2025-11-26T14:55:02.990' AS DateTime), CAST(N'2025-12-11T14:55:02.990' AS DateTime), NULL, 0, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (3, 9, 12, 6, NULL, CAST(N'2025-11-16T14:55:02.990' AS DateTime), CAST(N'2025-12-01T14:55:02.990' AS DateTime), NULL, 0, 5, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (4, 1, 3, 1, NULL, CAST(N'2025-10-06T14:55:02.990' AS DateTime), CAST(N'2025-10-21T14:55:02.990' AS DateTime), NULL, 1, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (5, 4, 4, 4, NULL, CAST(N'2025-11-06T14:55:02.990' AS DateTime), CAST(N'2025-11-21T14:55:02.990' AS DateTime), NULL, 1, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (6, 6, 5, 6, NULL, CAST(N'2025-10-27T14:55:02.990' AS DateTime), CAST(N'2025-11-11T14:55:02.990' AS DateTime), NULL, 0, 15, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (7, 3, 1, 1, NULL, CAST(N'2024-12-06T14:55:02.990' AS DateTime), CAST(N'2024-12-20T14:55:02.990' AS DateTime), NULL, 1, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (8, 11, 8, 4, NULL, CAST(N'2025-12-04T14:55:02.990' AS DateTime), CAST(N'2025-12-19T14:55:02.990' AS DateTime), NULL, 0, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (9, 13, 14, 11, NULL, CAST(N'2025-12-05T14:55:02.990' AS DateTime), CAST(N'2025-12-20T14:55:02.990' AS DateTime), NULL, 0, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (10, 14, 6, 2, NULL, CAST(N'2025-09-06T14:55:02.990' AS DateTime), CAST(N'2025-09-21T14:55:02.990' AS DateTime), NULL, 1, 5, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (11, 7, 10, 2, NULL, CAST(N'2024-12-06T14:55:02.990' AS DateTime), CAST(N'2024-12-21T14:55:02.990' AS DateTime), NULL, 0, 365, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
INSERT [dbo].[OduncIslemleri] ([OduncId], [EnvanterId], [UyeId], [VerenPersonelId], [AlanPersonelId], [OduncTarihi], [SonTeslimTarihi], [IadeTarihi], [IadeDurumu], [GecikmeGunSayisi], [CezaVarMi], [UzatmaSayisi], [MaksimumUzatmaHakki], [TeslimKondisyonu], [HasarVarMi], [HasarTutari], [IslemNotu], [HatirlatmaGonderildiMi], [AktifMi], [SilindiMi], [SistemKayitTarihi]) VALUES (12, 15, 11, 2, NULL, CAST(N'2025-12-03T14:55:02.990' AS DateTime), CAST(N'2025-12-18T14:55:02.990' AS DateTime), NULL, 0, 0, 0, 0, 2, NULL, 0, CAST(0.00 AS Decimal(10, 2)), NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[OduncIslemleri] OFF
GO
SET IDENTITY_INSERT [dbo].[CezaIslemleri] ON 

GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (1, 12, 3, NULL, N'Gecikme', CAST(5.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Bekliyor', NULL, NULL, NULL, N'5 gün gecikme', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (2, 5, 6, NULL, N'Gecikme', CAST(25.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Odenmedi', NULL, NULL, NULL, N'15 gün gecikme', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (3, 6, 10, NULL, N'Gecikme', CAST(10.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Odendi', NULL, NULL, NULL, N'Gecikmeli iade edildi', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (4, 10, 11, NULL, N'Kayip Kitap', CAST(60.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Bekliyor', NULL, NULL, NULL, N'Kitap kaybedildi', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (5, 3, NULL, NULL, N'Hasar', CAST(50.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Odendi', NULL, NULL, NULL, N'Kapak yırtık', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (6, 11, NULL, NULL, N'Uyelik', CAST(100.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Odendi', NULL, NULL, NULL, N'Yıllık aidat', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (7, 2, NULL, NULL, N'Gürültü', CAST(20.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Iptal', NULL, NULL, NULL, N'Yanlış tutanak', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
INSERT [dbo].[CezaIslemleri] ([CezaId], [UyeId], [OduncId], [IslemYapanPersonelId], [CezaTipi], [Tutar], [OdenenTutar], [OdemeDurumu], [OdemeTarihi], [OdemeYontemi], [MakbuzNo], [Aciklama], [OtomatikOlusturulduMu], [AfSebebi], [IptalEdildiMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi]) VALUES (8, 1, NULL, NULL, N'Hasar', CAST(15.00 AS Decimal(18, 2)), CAST(0.00 AS Decimal(18, 2)), N'Odendi', NULL, NULL, NULL, N'Sayfa karalanmış', 1, NULL, 0, 1, 0, CAST(N'2025-12-06T14:55:02.990' AS DateTime), NULL)
GO
SET IDENTITY_INSERT [dbo].[CezaIslemleri] OFF
GO
SET IDENTITY_INSERT [dbo].[Kitaplar_Yedek] ON 

GO
INSERT [dbo].[Kitaplar_Yedek] ([YedekId], [KitapId], [YayineviId], [KitapAdi], [OrijinalAdi], [AltBaslik], [ISBN13], [ISBN10], [DilKodu], [BaskiYili], [BaskiSayisi], [SayfaSayisi], [CiltTipi], [KagitTipi], [Boyutlar], [AgirlikGr], [KonuOzeti], [KapakResmiUrl], [DeweyKodu], [RafKoduPrefix], [YetiskinIcerikMi], [AktifMi], [SilindiMi], [OlusturmaTarihi], [GuncellemeTarihi], [GoruntulenmeSayisi], [IslemTarihi], [IslemYapanKullanici], [SilinmeDurumu]) VALUES (1, 16, 1, N'Trigger Deneme Kitabı', NULL, NULL, N'9780000000001', NULL, N'TUR', 2030, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, CAST(N'2026-04-21T14:57:32.740' AS DateTime), NULL, 0, CAST(N'2026-04-21T14:58:04.847' AS DateTime), N'DESKTOP-V7AJ4LR\saman', 1)
GO
SET IDENTITY_INSERT [dbo].[Kitaplar_Yedek] OFF
GO
SET IDENTITY_INSERT [dbo].[SistemLoglari] ON 

GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (1, N'LOGIN', N'Personeller', NULL, NULL, 1, NULL, NULL, N'Admin girişi başarılı', NULL, NULL, N'192.168.1.1', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (2, N'INSERT', N'Uyeler', NULL, NULL, 2, NULL, NULL, N'Yeni üye kaydı: U001', NULL, NULL, N'192.168.1.5', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (3, N'UPDATE', N'Kitaplar', NULL, NULL, 3, NULL, NULL, N'Stok güncellemesi', NULL, NULL, N'192.168.1.6', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (4, N'DELETE', N'Rezervasyonlar', NULL, NULL, 1, NULL, NULL, N'İptal edilen rezervasyon silindi', NULL, NULL, N'192.168.1.1', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (5, N'ERROR', N'Sistem', NULL, NULL, NULL, NULL, NULL, N'Mail sunucusu yanıt vermedi', NULL, NULL, N'127.0.0.1', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (6, N'LOGIN', N'Uyeler', NULL, NULL, 100, NULL, NULL, N'Üye portal girişi', NULL, NULL, N'88.255.12.34', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (7, N'LOGOUT', N'Personeller', NULL, NULL, 2, NULL, NULL, N'Çıkış yapıldı', NULL, NULL, N'192.168.1.5', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (8, N'INSERT', N'OduncIslemleri', NULL, NULL, 6, NULL, NULL, N'Ödünç verme işlemi', NULL, NULL, N'192.168.1.10', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (9, N'WARNING', N'Envanter', NULL, NULL, 1, NULL, NULL, N'Stok kritik seviyede: ISBN-978...', NULL, NULL, N'SYSTEM', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
INSERT [dbo].[SistemLoglari] ([LogId], [IslemTuru], [TabloAdi], [KayitId], [KullaniciTipi], [KullaniciId], [EskiVeriJson], [YeniVeriJson], [Aciklama], [HataKodu], [HataMesaji], [IpAdresi], [MacAdresi], [UserAgent], [SunucuAdi], [SessionId], [IslemSuresiMs], [LogSeviyesi], [OlusturmaTarihi], [ArsivlendiMi]) VALUES (10, N'BATCH', N'Multiple', NULL, NULL, 1, NULL, NULL, N'Gece yarısı yedekleme', NULL, NULL, N'SYSTEM', NULL, NULL, NULL, NULL, NULL, N'INFO', CAST(N'2025-12-06T14:55:02.993' AS DateTime), 0)
GO
SET IDENTITY_INSERT [dbo].[SistemLoglari] OFF
GO

-- ===== Ä°LÄ°ÅKÄ°LER (FOREIGN KEY) =====
ALTER TABLE [dbo].[CezaIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Ceza_Odunc] FOREIGN KEY([OduncId])
REFERENCES [dbo].[OduncIslemleri] ([OduncId])
GO
ALTER TABLE [dbo].[CezaIslemleri] CHECK CONSTRAINT [FK_Ceza_Odunc]
GO
ALTER TABLE [dbo].[CezaIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Ceza_Personel] FOREIGN KEY([IslemYapanPersonelId])
REFERENCES [dbo].[Personeller] ([PersonelId])
GO
ALTER TABLE [dbo].[CezaIslemleri] CHECK CONSTRAINT [FK_Ceza_Personel]
GO
ALTER TABLE [dbo].[CezaIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Ceza_Uye] FOREIGN KEY([UyeId])
REFERENCES [dbo].[Uyeler] ([UyeId])
GO
ALTER TABLE [dbo].[CezaIslemleri] CHECK CONSTRAINT [FK_Ceza_Uye]
GO
ALTER TABLE [dbo].[Envanter]  WITH CHECK ADD  CONSTRAINT [FK_Envanter_Kitap] FOREIGN KEY([KitapId])
REFERENCES [dbo].[Kitaplar] ([KitapId])
GO
ALTER TABLE [dbo].[Envanter] CHECK CONSTRAINT [FK_Envanter_Kitap]
GO
ALTER TABLE [dbo].[Envanter]  WITH CHECK ADD  CONSTRAINT [FK_Envanter_Raf] FOREIGN KEY([RafId])
REFERENCES [dbo].[Raflar] ([RafId])
GO
ALTER TABLE [dbo].[Envanter] CHECK CONSTRAINT [FK_Envanter_Raf]
GO
ALTER TABLE [dbo].[Envanter]  WITH CHECK ADD  CONSTRAINT [FK_Envanter_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Envanter] CHECK CONSTRAINT [FK_Envanter_Sube]
GO
ALTER TABLE [dbo].[Envanter]  WITH CHECK ADD  CONSTRAINT [FK_Envanter_Tedarikci] FOREIGN KEY([TedarikciId])
REFERENCES [dbo].[Tedarikciler] ([TedarikciId])
GO
ALTER TABLE [dbo].[Envanter] CHECK CONSTRAINT [FK_Envanter_Tedarikci]
GO
ALTER TABLE [dbo].[Etkinlikler]  WITH CHECK ADD  CONSTRAINT [FK_Etkinlik_Personel] FOREIGN KEY([SorumluPersonelId])
REFERENCES [dbo].[Personeller] ([PersonelId])
GO
ALTER TABLE [dbo].[Etkinlikler] CHECK CONSTRAINT [FK_Etkinlik_Personel]
GO
ALTER TABLE [dbo].[Etkinlikler]  WITH CHECK ADD  CONSTRAINT [FK_Etkinlik_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Etkinlikler] CHECK CONSTRAINT [FK_Etkinlik_Sube]
GO
ALTER TABLE [dbo].[Kategoriler]  WITH CHECK ADD  CONSTRAINT [FK_Kategori_UstKategori] FOREIGN KEY([UstKategoriId])
REFERENCES [dbo].[Kategoriler] ([KategoriId])
GO
ALTER TABLE [dbo].[Kategoriler] CHECK CONSTRAINT [FK_Kategori_UstKategori]
GO
ALTER TABLE [dbo].[KitapKategorileri]  WITH CHECK ADD  CONSTRAINT [FK_KK_Kategori] FOREIGN KEY([KategoriId])
REFERENCES [dbo].[Kategoriler] ([KategoriId])
GO
ALTER TABLE [dbo].[KitapKategorileri] CHECK CONSTRAINT [FK_KK_Kategori]
GO
ALTER TABLE [dbo].[KitapKategorileri]  WITH CHECK ADD  CONSTRAINT [FK_KK_Kitap] FOREIGN KEY([KitapId])
REFERENCES [dbo].[Kitaplar] ([KitapId])
GO
ALTER TABLE [dbo].[KitapKategorileri] CHECK CONSTRAINT [FK_KK_Kitap]
GO
ALTER TABLE [dbo].[Kitaplar]  WITH CHECK ADD  CONSTRAINT [FK_Kitap_Yayinevi] FOREIGN KEY([YayineviId])
REFERENCES [dbo].[Yayinevleri] ([YayineviId])
GO
ALTER TABLE [dbo].[Kitaplar] CHECK CONSTRAINT [FK_Kitap_Yayinevi]
GO
ALTER TABLE [dbo].[KitapYazarlari]  WITH CHECK ADD  CONSTRAINT [FK_KY_Kitap] FOREIGN KEY([KitapId])
REFERENCES [dbo].[Kitaplar] ([KitapId])
GO
ALTER TABLE [dbo].[KitapYazarlari] CHECK CONSTRAINT [FK_KY_Kitap]
GO
ALTER TABLE [dbo].[KitapYazarlari]  WITH CHECK ADD  CONSTRAINT [FK_KY_Yazar] FOREIGN KEY([YazarId])
REFERENCES [dbo].[Yazarlar] ([YazarId])
GO
ALTER TABLE [dbo].[KitapYazarlari] CHECK CONSTRAINT [FK_KY_Yazar]
GO
ALTER TABLE [dbo].[KutuphaneSubeleri]  WITH CHECK ADD  CONSTRAINT [FK_Subeler_Sehir] FOREIGN KEY([SehirId])
REFERENCES [dbo].[Sehirler] ([SehirId])
GO
ALTER TABLE [dbo].[KutuphaneSubeleri] CHECK CONSTRAINT [FK_Subeler_Sehir]
GO
ALTER TABLE [dbo].[OduncIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Odunc_AlanPer] FOREIGN KEY([AlanPersonelId])
REFERENCES [dbo].[Personeller] ([PersonelId])
GO
ALTER TABLE [dbo].[OduncIslemleri] CHECK CONSTRAINT [FK_Odunc_AlanPer]
GO
ALTER TABLE [dbo].[OduncIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Odunc_Envanter] FOREIGN KEY([EnvanterId])
REFERENCES [dbo].[Envanter] ([EnvanterId])
GO
ALTER TABLE [dbo].[OduncIslemleri] CHECK CONSTRAINT [FK_Odunc_Envanter]
GO
ALTER TABLE [dbo].[OduncIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Odunc_Uye] FOREIGN KEY([UyeId])
REFERENCES [dbo].[Uyeler] ([UyeId])
GO
ALTER TABLE [dbo].[OduncIslemleri] CHECK CONSTRAINT [FK_Odunc_Uye]
GO
ALTER TABLE [dbo].[OduncIslemleri]  WITH CHECK ADD  CONSTRAINT [FK_Odunc_VerenPer] FOREIGN KEY([VerenPersonelId])
REFERENCES [dbo].[Personeller] ([PersonelId])
GO
ALTER TABLE [dbo].[OduncIslemleri] CHECK CONSTRAINT [FK_Odunc_VerenPer]
GO
ALTER TABLE [dbo].[Personeller]  WITH CHECK ADD  CONSTRAINT [FK_Personel_Rol] FOREIGN KEY([RolId])
REFERENCES [dbo].[Roller] ([RolId])
GO
ALTER TABLE [dbo].[Personeller] CHECK CONSTRAINT [FK_Personel_Rol]
GO
ALTER TABLE [dbo].[Personeller]  WITH CHECK ADD  CONSTRAINT [FK_Personel_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Personeller] CHECK CONSTRAINT [FK_Personel_Sube]
GO
ALTER TABLE [dbo].[Raflar]  WITH CHECK ADD  CONSTRAINT [FK_Raf_Personel] FOREIGN KEY([SorumluPersonelId])
REFERENCES [dbo].[Personeller] ([PersonelId])
GO
ALTER TABLE [dbo].[Raflar] CHECK CONSTRAINT [FK_Raf_Personel]
GO
ALTER TABLE [dbo].[Raflar]  WITH CHECK ADD  CONSTRAINT [FK_Raf_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Raflar] CHECK CONSTRAINT [FK_Raf_Sube]
GO
ALTER TABLE [dbo].[Rezervasyonlar]  WITH CHECK ADD  CONSTRAINT [FK_Rez_Envanter] FOREIGN KEY([EnvanterId])
REFERENCES [dbo].[Envanter] ([EnvanterId])
GO
ALTER TABLE [dbo].[Rezervasyonlar] CHECK CONSTRAINT [FK_Rez_Envanter]
GO
ALTER TABLE [dbo].[Rezervasyonlar]  WITH CHECK ADD  CONSTRAINT [FK_Rez_Kitap] FOREIGN KEY([KitapId])
REFERENCES [dbo].[Kitaplar] ([KitapId])
GO
ALTER TABLE [dbo].[Rezervasyonlar] CHECK CONSTRAINT [FK_Rez_Kitap]
GO
ALTER TABLE [dbo].[Rezervasyonlar]  WITH CHECK ADD  CONSTRAINT [FK_Rez_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Rezervasyonlar] CHECK CONSTRAINT [FK_Rez_Sube]
GO
ALTER TABLE [dbo].[Rezervasyonlar]  WITH CHECK ADD  CONSTRAINT [FK_Rez_Uye] FOREIGN KEY([UyeId])
REFERENCES [dbo].[Uyeler] ([UyeId])
GO
ALTER TABLE [dbo].[Rezervasyonlar] CHECK CONSTRAINT [FK_Rez_Uye]
GO
ALTER TABLE [dbo].[Sehirler]  WITH CHECK ADD  CONSTRAINT [FK_Sehirler_Ulke] FOREIGN KEY([UlkeId])
REFERENCES [dbo].[Ulkeler] ([UlkeId])
GO
ALTER TABLE [dbo].[Sehirler] CHECK CONSTRAINT [FK_Sehirler_Ulke]
GO
ALTER TABLE [dbo].[Tedarikciler]  WITH CHECK ADD  CONSTRAINT [FK_Tedarikci_Sehir] FOREIGN KEY([SehirId])
REFERENCES [dbo].[Sehirler] ([SehirId])
GO
ALTER TABLE [dbo].[Tedarikciler] CHECK CONSTRAINT [FK_Tedarikci_Sehir]
GO
ALTER TABLE [dbo].[Uyeler]  WITH CHECK ADD  CONSTRAINT [FK_Uye_Sube] FOREIGN KEY([SubeId])
REFERENCES [dbo].[KutuphaneSubeleri] ([SubeId])
GO
ALTER TABLE [dbo].[Uyeler] CHECK CONSTRAINT [FK_Uye_Sube]
GO
ALTER TABLE [dbo].[Yayinevleri]  WITH CHECK ADD  CONSTRAINT [FK_Yayinevi_Sehir] FOREIGN KEY([SehirId])
REFERENCES [dbo].[Sehirler] ([SehirId])
GO
ALTER TABLE [dbo].[Yayinevleri] CHECK CONSTRAINT [FK_Yayinevi_Sehir]
GO
ALTER TABLE [dbo].[Yazarlar]  WITH CHECK ADD  CONSTRAINT [FK_Yazar_Ulke] FOREIGN KEY([UlkeId])
REFERENCES [dbo].[Ulkeler] ([UlkeId])
GO
ALTER TABLE [dbo].[Yazarlar] CHECK CONSTRAINT [FK_Yazar_Ulke]
GO

-- ===== FONKSÄ°YONLAR, VIEW'LAR VE STORED PROCEDURE'LAR =====
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION dbo.fn_KategoriGecikmeCezasiHesapla (@KategoriId INT, @GecikmeGunSayisi INT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @GunlukCeza DECIMAL(10,2);
    DECLARE @ToplamCeza DECIMAL(18,2);
    
    SELECT @GunlukCeza = GecikmeCezasiGunluk 
    FROM dbo.Kategoriler 
    WHERE KategoriId = @KategoriId;
    
    SET @ToplamCeza = ISNULL(@GunlukCeza, 0) * ISNULL(@GecikmeGunSayisi, 0);
    
    RETURN @ToplamCeza;
END

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION dbo.fn_UyeToplamBorcHesapla (@UyeId INT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @ToplamBorc DECIMAL(18,2);

    SELECT @ToplamBorc = SUM(KalanTutar) 
    FROM dbo.CezaIslemleri 
    WHERE UyeId = @UyeId AND IptalEdildiMi = 0;
    
    -- Eğer üyenin hiç cezası yoksa NULL dönmemesi için 0 atıyoruz
    RETURN ISNULL(@ToplamBorc, 0);
END

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION dbo.fn_KitapAramaFiltresi (@Kelime NVARCHAR(50), @MinBaskiYili INT)
RETURNS TABLE
AS
RETURN 
(
    SELECT 
        KitapId, 
        KitapAdi, 
        ISBN13, 
        BaskiYili, 
        SayfaSayisi, 
        RafKoduPrefix
    FROM dbo.Kitaplar
    WHERE KitapAdi LIKE '%' + @Kelime + '%' 
      AND BaskiYili >= @MinBaskiYili
      AND AktifMi = 1 
      AND SilindiMi = 0
);

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE FUNCTION dbo.fn_UyeOdenmemisCezalarListesi (@UyeId INT)
RETURNS TABLE
AS
RETURN 
(
    SELECT 
        CezaId, 
        CezaTipi, 
        Tutar, 
        KalanTutar, 
        OdemeDurumu, 
        OlusturmaTarihi AS CezaTarihi
    FROM dbo.CezaIslemleri
    WHERE UyeId = @UyeId 
      AND KalanTutar > 0 
      AND IptalEdildiMi = 0
);

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW vw_AktifOduncIslemleri
AS
SELECT 
    u.UyeNo, 
    u.Ad + ' ' + u.Soyad AS UyeAdSoyad, 
    o.OduncTarihi, 
    o.SonTeslimTarihi, 
    o.IadeDurumu,
    o.CezaVarMi
FROM dbo.Uyeler u
INNER JOIN dbo.OduncIslemleri o ON u.UyeId = o.UyeId;

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW vw_KategoriHiyerarsisi
AS
SELECT 
    Alt.KategoriAdi AS AltKategori, 
    Alt.YasSiniri,
    Ust.KategoriAdi AS UstKategori
FROM dbo.Kategoriler Alt
RIGHT OUTER JOIN dbo.Kategoriler Ust ON Alt.UstKategoriId = Ust.KategoriId;

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW vw_SistemUyeOduncDenetimi
AS
SELECT 
    u.UyeId,
    u.Ad + ' ' + u.Soyad AS UyeBilgisi,
    u.Durum AS UyelikDurumu,
    o.OduncId,
    o.GecikmeGunSayisi,
    o.HasarTutari
FROM dbo.Uyeler u
FULL OUTER JOIN dbo.OduncIslemleri o ON u.UyeId = o.UyeId;

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW vw_TumUyelerVeIslemGecmisi
AS
SELECT 
    u.UyeNo, 
    u.TCKimlikNo,
    u.Ad, 
    u.Soyad, 
    u.UyelikTipi,
    o.OduncId,
    o.IslemNotu
FROM dbo.Uyeler u
LEFT OUTER JOIN dbo.OduncIslemleri o ON u.UyeId = o.UyeId;

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE sp_UlkeSehirSubeEkle_Transaction
    -- Ülke Parametreleri
    @UlkeAdi NVARCHAR(100),
    @IkiHarfliKod CHAR(2),
    @UcHarfliKod CHAR(3),
    @TelefonKodu VARCHAR(10),
    -- Şehir Parametreleri
    @SehirAdi NVARCHAR(100),
    -- Şube Parametreleri
    @SubeAdi NVARCHAR(150),
    @SubeKodu VARCHAR(20),
    @AdresSatiri1 NVARCHAR(200),
    @Eposta VARCHAR(100) -- Hata denemesi yapmak için bu parametreyi kullanabilirsin (içinde @ olmamalı)
AS
BEGIN
    SET NOCOUNT ON;

    -- Transaction'ı başlatıyoruz
    BEGIN TRANSACTION;

    BEGIN TRY
        -- 1. ADIM: Ülke Ekleme
        INSERT INTO dbo.Ulkeler (UlkeAdi, IkiHarfliKod, UcHarfliKod, TelefonKodu)
        VALUES (@UlkeAdi, @IkiHarfliKod, @UcHarfliKod, @TelefonKodu);

        -- Eklenen ülkenin otomatik oluşan ID'sini değişkene alıyoruz
        DECLARE @YeniUlkeId INT = SCOPE_IDENTITY();

        -- 2. ADIM: Şehir Ekleme (Yeni ülke ID'sini kullanarak)
        INSERT INTO dbo.Sehirler (UlkeId, SehirAdi)
        VALUES (@YeniUlkeId, @SehirAdi);

        -- Eklenen şehrin otomatik oluşan ID'sini değişkene alıyoruz
        DECLARE @YeniSehirId INT = SCOPE_IDENTITY();

        -- 3. ADIM: Şube Ekleme (Yeni şehir ID'sini kullanarak)
        INSERT INTO dbo.KutuphaneSubeleri (SehirId, SubeAdi, SubeKodu, AdresSatiri1, Eposta)
        VALUES (@YeniSehirId, @SubeAdi, @SubeKodu, @AdresSatiri1, @Eposta);

        -- Eğer buraya kadar kod hata vermeden geldiyse, tüm kayıtlar başarılı demektir.
        -- İşlemi kalıcı olarak onaylıyoruz (COMMIT)
        COMMIT TRANSACTION;
        PRINT 'İşlem Başarılı: Ülke, Şehir ve Şube sırasıyla eklendi.';

    END TRY
    BEGIN CATCH
        -- Eğer yukarıdaki INSERT işlemlerinin herhangi birinde (1, 2 veya 3. adımda) 
        -- kısıtlama ihlali veya başka bir SQL hatası oluşursa kod buraya düşer.
        
        -- Yapılan tüm işlemleri (eklenmiş olsa bile) geri alıyoruz (ROLLBACK)
        ROLLBACK TRANSACTION;
        
        -- Hocanın görmesi için hatanın ne olduğunu ekrana yazdırıyoruz
        PRINT 'HATA OLUŞTU! İşlem iptal edildi (Rollback). Hata Detayı: ' + ERROR_MESSAGE();
    END CATCH
END

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE sp_UyeEkle
    @SubeId INT,
    @Ad NVARCHAR(50),
    @Soyad NVARCHAR(50),
    @TCKimlikNo CHAR(11),
    @UyeNo VARCHAR(20),
    @Eposta VARCHAR(100) = NULL,
    @Telefon VARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.Uyeler (SubeId, Ad, Soyad, TCKimlikNo, UyeNo, Eposta, Telefon)
    VALUES (@SubeId, @Ad, @Soyad, @TCKimlikNo, @UyeNo, @Eposta, @Telefon);
END

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE sp_UyeGuncelle
    @UyeId INT,
    @Eposta VARCHAR(100),
    @Telefon VARCHAR(20),
    @Adres NVARCHAR(255),
    @Durum NVARCHAR(20),
    @AktifMi BIT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Uyeler
    SET Eposta = @Eposta,
        Telefon = @Telefon,
        Adres = @Adres,
        Durum = @Durum,
        AktifMi = @AktifMi
    WHERE UyeId = @UyeId;
END

GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE sp_UyeSil
    @UyeId INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.Uyeler
    SET AktifMi = 0,
        Durum = 'Pasif',
        UyelikBitisTarihi = GETDATE()
    WHERE UyeId = @UyeId;
END

GO

-- ===== TRIGGERLAR =====
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER trg_Kitaplar_AfterInsert
ON [dbo].[Kitaplar]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [dbo].[Kitaplar_Yedek] (
        KitapId, YayineviId, KitapAdi, OrijinalAdi, AltBaslik, ISBN13, ISBN10,
        DilKodu, BaskiYili, BaskiSayisi, SayfaSayisi, CiltTipi, KagitTipi, Boyutlar,
        AgirlikGr, KonuOzeti, KapakResmiUrl, DeweyKodu, RafKoduPrefix, YetiskinIcerikMi,
        AktifMi, SilindiMi, OlusturmaTarihi, GuncellemeTarihi, GoruntulenmeSayisi,
        IslemTarihi, IslemYapanKullanici, SilinmeDurumu
    )
    SELECT
        KitapId, YayineviId, KitapAdi, OrijinalAdi, AltBaslik, ISBN13, ISBN10,
        DilKodu, BaskiYili, BaskiSayisi, SayfaSayisi, CiltTipi, KagitTipi, Boyutlar,
        AgirlikGr, KonuOzeti, KapakResmiUrl, DeweyKodu, RafKoduPrefix, YetiskinIcerikMi,
        AktifMi, SilindiMi, OlusturmaTarihi, GuncellemeTarihi, GoruntulenmeSayisi,
        GETDATE(), SYSTEM_USER, 0
    FROM inserted;
END

GO
ALTER TABLE [dbo].[Kitaplar] ENABLE TRIGGER [trg_Kitaplar_AfterInsert]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER trg_Kitaplar_AfterUpdate
ON [dbo].[Kitaplar]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE y
    SET 
        y.YayineviId = i.YayineviId,
        y.KitapAdi = i.KitapAdi,
        y.OrijinalAdi = i.OrijinalAdi,
        y.AltBaslik = i.AltBaslik,
        y.ISBN13 = i.ISBN13,
        y.ISBN10 = i.ISBN10,
        y.DilKodu = i.DilKodu,
        y.BaskiYili = i.BaskiYili,
        y.BaskiSayisi = i.BaskiSayisi,
        y.SayfaSayisi = i.SayfaSayisi,
        y.CiltTipi = i.CiltTipi,
        y.KagitTipi = i.KagitTipi,
        y.Boyutlar = i.Boyutlar,
        y.AgirlikGr = i.AgirlikGr,
        y.KonuOzeti = i.KonuOzeti,
        y.KapakResmiUrl = i.KapakResmiUrl,
        y.DeweyKodu = i.DeweyKodu,
        y.RafKoduPrefix = i.RafKoduPrefix,
        y.YetiskinIcerikMi = i.YetiskinIcerikMi,
        y.AktifMi = i.AktifMi,
        y.SilindiMi = i.SilindiMi,
        y.OlusturmaTarihi = i.OlusturmaTarihi,
        y.GuncellemeTarihi = i.GuncellemeTarihi,
        y.GoruntulenmeSayisi = i.GoruntulenmeSayisi,
        y.IslemTarihi = GETDATE(),
        y.IslemYapanKullanici = SYSTEM_USER
    FROM [dbo].[Kitaplar_Yedek] y
    INNER JOIN inserted i ON y.KitapId = i.KitapId;
END

GO
ALTER TABLE [dbo].[Kitaplar] ENABLE TRIGGER [trg_Kitaplar_AfterUpdate]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER trg_Kitaplar_InsteadOfDelete
ON [dbo].[Kitaplar]
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- 1. Ana tabloda kaydı silmek yerine 'SilindiMi' durumunu true yapalım ve pasife çekelim.
    UPDATE k
    SET k.SilindiMi = 1, k.AktifMi = 0
    FROM [dbo].[Kitaplar] k
    INNER JOIN deleted d ON k.KitapId = d.KitapId;

    -- 2. Yedek tabloda hocanın özellikle istediği 'SilinmeDurumu' kolonunu true yapalım.
    UPDATE y
    SET y.SilinmeDurumu = 1,
        y.IslemTarihi = GETDATE(),
        y.IslemYapanKullanici = SYSTEM_USER
    FROM [dbo].[Kitaplar_Yedek] y
    INNER JOIN deleted d ON y.KitapId = d.KitapId;
END

GO
ALTER TABLE [dbo].[Kitaplar] ENABLE TRIGGER [trg_Kitaplar_InsteadOfDelete]
GO
SET NOEXEC OFF;
GO
