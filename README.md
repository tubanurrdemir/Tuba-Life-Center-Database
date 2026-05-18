# Tuba Demir Life Center - İlişkisel Veritabanı Tasarım Projesi

Bu depo, **Tuba Demir Life Center** isimli spor ve yaşam merkezinin operasyonel süreçlerini yönetmek amacıyla sıfırdan tasarlanmış, bütünüyle normalize edilmiş (**3NF**) bir ilişkisel veritabanı altyapısı içermektedir.

## Proje Senaryosu ve Amaç
Projenin amacı; gerçek bir işletmenin günlük iş süreçlerini eksiksiz destekleyebilecek, ölçeklenebilir, tutarlı ve veri tekrarından arındırılmış bir veritabanı şeması inşa etmektir. 

Tasarım sürecinde hazır bir şema kullanılmamış; tüm tablo ilişkileri, kısıtlamalar ve iş kuralları **bireysel araştırma, sektörel mantık ve veri modelleme analizi** doğrultusunda bağımsız olarak geliştirilmiştir.

---

## Desteklenen İş Süreçleri (Modüller)
Tasarım, merkezin operasyonel ihtiyaç duyduğu şu 8 temel iş sürecini eksiksiz yönetmektedir:
* **Üye Yönetimi:** Üye kişisel bilgileri, paket eşleştirmeleri ve iletişim verileri takibi.
* **Eğitmen Yönetimi:** Merkez bünyesindeki eğitmenlerin takibi ve seans atamaları.
* **Üyelik Paketleri ve Ücretlendirme:** Farklı süre ve fiyat politikalarına sahip dinamik paket yönetimi.
* **Ders Planlama (Schedules):** Eğitmen, ders, salon kapasitesi ve zaman damgalı seans yönetimi.
* **Üye Giriş-Çıkış Takibi:** `TIMESTAMPTZ` ile tam zamanlı devamlılık ve yoklama kontrolü.
* **Eğitmen Komisyon Hesaplama:** Sabit taban ücret ve ders bazlı komisyon oranları ile finansal yönetim.
* **Makine Bakım Takibi:** Ekipman durumları (Aktif, Arızalı, Bakımda) ve bakım maliyet günlükleri.
* **Ek Gider ve Masraf Yönetimi:** Kira, fatura, pazarlama gibi kurumsal harcamaların ve ödeme durumlarının takibi.

---

##  Teknik Tasarım Prensipleri ve Mimari Özellikler
* **Üçüncü Normal Form (3NF):** Tüm tablolar veri tekrarını önleyecek, ekleme/silme anomali risklerini ortadan kaldıracak şekilde 3NF standartlarına tam uygun tasarlanmıştır.
* **Veri Bütünlüğü (Data Integrity):** Gelişmiş `PRIMARY KEY` ve `FOREIGN KEY` bağlantıları kurulmuş, üye silinmelerinde sistem tutarlılığını korumak için `ON DELETE CASCADE` kısıtlamaları uygulanmıştır.
* **Performans ve Tip Güvenliği:** Cinsiyet, ödeme durumları ve harcama kategorileri gibi belirli seçenekler için `ENUM` özel veri tipleri tanımlanarak hatalı veri girişleri mimari seviyede engellenmiştir.
* **Finansal Hassasiyet:** Ücret ve komisyon tutarlarında yuvarlama hatalarını önlemek adına `NUMERIC(10,2)` veri tipi tercih edilmiştir.
