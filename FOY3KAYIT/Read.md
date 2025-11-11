# Personel Yönetimi İlişkisel Veritabanı Projesi

Bu GitHub deposu, eğitim amaçlı tasarlanmış dört tablodan oluşan (Çalışanlar, Birimler, Unvan, İkramiye) basit bir **ilişkisel personel yönetim sistemi** veritabanı projesini içerir.

Proje, temel veritabanı yönetim sistemleri (VTYS) prensiplerini ve **SQL** dilinin temelden ileri seviye sorgulama yeteneklerini göstermektedir.

## 📁 Dosya Yapısı ve İçerik Özeti

Bu depoda, veritabanını oluşturmak ve test etmek için gerekli tüm SQL sorguları bulunmaktadır:

| Dosya Adı | İçerik | Açıklama |
| :--- | :--- | :--- |
| `01_Veritabani_Olusturma.sql` | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY` | Projenin temelini oluşturan **`birimler`**, **`calisanlar`**, **`unvan`** ve **`ikramiye`** tablolarının oluşturulması ve aralarındaki ilişkilerin tanımlanması. |
| `02_Veri_Ekleme.sql` | `INSERT INTO` | Veri bütünlüğü kısıtlamalarına dikkat edilerek, tüm tablolara örnek verilerin başarılı bir şekilde eklenmesi. Özellikle mükerrer kayıtlara izin verilen tablolardaki veri giriş stratejisini gösterir. |
| `03_Ileri_Seviye_Sorgular.sql` | `SELECT`, `JOIN`, `GROUP BY`, `HAVING`, `TOP`, `WITH (CTE)` | Çalışan ve birim bilgilerini birleştiren, gruplama yapan, en yüksek maaşlı çalışanı bulan ve maaş aralığına göre filtreleme yapan **10 adet karmaşık analiz sorgusu** yer almaktadır. |

## 💡 Projenin Teknik Odak Noktaları

1.  **Kısıtlama Yönetimi:** Veri tutarlılığını sağlamak için `calisanlar` ve `birimler` tablolarında **Primary Key (PK)** kısıtlamaları kullanılmıştır.
2.  **Esnek İlişkiler:** Bir çalışanın birden fazla unvan ve ikramiye kaydına sahip olabilmesi için, **`unvan`** ve **`ikramiye`** tablolarına PK atanmamış, yalnızca **Foreign Key (FK)** ile ana tabloya (`calisanlar`) bağımlılık sağlanmıştır.
3.  **İlişkisel Sorgulama:** Proje, çoklu `INNER JOIN` işlemlerinin, `GROUP BY/HAVING` gruplamalarının ve `ROW_NUMBER()` gibi ileri seviye SQL fonksiyonlarının (Window Functions) pratik kullanımını göstermektedir.