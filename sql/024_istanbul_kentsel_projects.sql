-- 024: İstanbul kentsel dönüşüm projeleri
-- 3 mevcut proje güncelleme (güneş, konak, begonvil) + 2 yeni ekleme (şehzade, uğurlar)
-- Tüm projeler is_urban_renewal=1 ve city_key='tr-ib' (İstanbul/Kadıköy) ile işaretlendi.
-- Idempotent: tekrar çalıştırılabilir.

-- ================================================================
-- 1. GÜNEŞ APARTMANI – güncelleme
-- ================================================================
UPDATE projects SET
  title_tr = 'Güneş Apartmanı',
  title_en = 'Güneş Apartmanı',
  title_ar = 'أبارتمان غونيش',
  title_de = 'Güneş Apartmanı',
  subtitle_tr = '23 Adet 3+1 · Kadıköy / İstanbul · Bağdat Caddesi yakını',
  subtitle_en = '23 Units 3+1 · Kadıköy / İstanbul · Near Bağdat Avenue',
  subtitle_ar = '23 وحدة 3+1 · كاديكوي / إسطنبول · قرب شارع بغداد',
  subtitle_de = '23 Wohnungen 3+1 · Kadıköy / İstanbul · Nähe Bağdat Caddesi',
  description_tr = '4.500 m² inşaat alanı üzerine yükselen 11 katlı Güneş Apartmanı, Kadıköy / İstanbul''un kalbinde Operatör Cemil Topuzlu Caddesi üzerinde yer almaktadır. Bağdat Caddesi, Caddebostan Sahil Yolu, 60. Yıl Parkı, Özgürlük Parkı ve metro istasyonuna yakın konumuyla öne çıkan proje; 23 adet 3+1 daireden oluşmaktadır.',
  description_en = 'Rising across 4,500 m² of construction area, the 11-storey Güneş Apartment is located on Operatör Cemil Topuzlu Street in the heart of Kadıköy / Istanbul. The project stands out for its proximity to Bağdat Avenue, Caddebostan Seafront Road, 60th Year Park, Özgürlük Park, and the metro station, and comprises 23 apartments of 3+1 layout.',
  description_ar = 'يرتفع مبنى أبارتمان غونيش المؤلف من 11 طابقاً على مساحة بناء 4.500 م²، ويقع في قلب كاديكوي / إسطنبول على شارع أوبيراتور جميل توبوزلو. يتميز المشروع بقربه من شارع بغداد وشارع بحر جاديبوستان وحديقة السنة الستين وحديقة الحرية ومحطة المترو، ويضم 23 شقة من نوع 3+1.',
  description_de = 'Das 11-stöckige Güneş Apartment mit 4.500 m² Baufläche liegt im Herzen von Kadıköy / Istanbul an der Operatör Cemil Topuzlu Straße. Das Projekt besticht durch die Nähe zur Bağdat Avenue, Caddebostan Strandpromenade, 60. Yıl Park, Özgürlük Park und der Metrostation, und umfasst 23 Wohnungen im 3+1 Layout.',
  cat = 'İstanbul',
  loc = 'Kadıköy / İstanbul',
  city_key = 'tr-ib',
  district = 'Kadıköy',
  area = '4.500 m²',
  concept = 'Kentsel Dönüşüm & Prestijli Konut',
  is_urban_renewal = 1,
  features = '[{"icon":"fa-location-dot","title_tr":"Merkezi Konum","sub_tr":"Bağdat Cd, Caddebostan, Metro yakını","title_en":"Prime Location","sub_en":"Near Bağdat Ave, Caddebostan, Metro","title_ar":"موقع مركزي","sub_ar":"قرب شارع بغداد وجاديبوستان والمترو"},{"icon":"fa-train-subway","title_tr":"Metro Erişimi","sub_tr":"Yakın metro istasyonu","title_en":"Metro Access","sub_en":"Nearby metro station","title_ar":"وصول للمترو","sub_ar":"محطة مترو قريبة"},{"icon":"fa-elevator","title_tr":"Asansör","sub_tr":"Panoramik veya standart asansör","title_en":"Elevator","sub_en":"Panoramic or standard elevator","title_ar":"مصعد","sub_ar":"بانورامي أو عادي"},{"icon":"fa-square-parking","title_tr":"Kapalı Otopark","sub_tr":"Bağımsız bölümlere ayrılmış yer","title_en":"Indoor Parking","sub_en":"Dedicated space per unit","title_ar":"موقف مغلق","sub_ar":"مكان مخصص لكل وحدة"},{"icon":"fa-shield-halved","title_tr":"7/24 Güvenlik","sub_tr":"Kamera ve kontrollü giriş","title_en":"24/7 Security","sub_en":"CCTV and controlled access","title_ar":"أمن 24/7","sub_ar":"كاميرات ودخول مُدار"},{"icon":"fa-solar-panel","title_tr":"Enerji Verimliliği","sub_tr":"Yalıtım ve tasarruflu sistemler","title_en":"Energy Efficiency","sub_en":"Insulation and efficient systems","title_ar":"كفاءة الطاقة","sub_ar":"عزل وأنظمة موفرة"},{"icon":"fa-chart-line","title_tr":"Yatırım Değeri","sub_tr":"Bölgede değer artışı","title_en":"Investment Value","sub_en":"Value growth in the area","title_ar":"قيمة استثمارية","sub_ar":"نمو القيمة في المنطقة"},{"icon":"fa-star","title_tr":"Prestij","sub_tr":"Sıra dışı mimari ve konfor","title_en":"Prestige","sub_en":"Distinctive architecture and comfort","title_ar":"هيبة","sub_ar":"عمارة مميزة وراحة"}]'
WHERE slug = 'gunes-apartmani';

-- ================================================================
-- 2. KONAK APARTMANI – güncelleme
-- ================================================================
UPDATE projects SET
  title_tr = 'Konak Apartmanı',
  title_en = 'Konak Apartmanı',
  title_ar = 'أبارتمان كوناك',
  title_de = 'Konak Apartmanı',
  subtitle_tr = '24 Adet 3+1 · Göztepe / İstanbul · Tünek Sokak',
  subtitle_en = '24 Units 3+1 · Göztepe / İstanbul · Tünek Street',
  subtitle_ar = '24 وحدة 3+1 · جوزتيبه / إسطنبول · شارع تونيك',
  subtitle_de = '24 Wohnungen 3+1 · Göztepe / İstanbul · Tünek Straße',
  description_tr = '3.900 m² inşaat alanına sahip Konak Apartmanı, İstanbul''un gözde semtlerinden Göztepe''de, Tünek Sokak üzerinde yükselmektedir. 24 adet 3+1 daireden oluşan proje, Göztepe''nin merkezi konumu ve ulaşım avantajlarıyla öne çıkmaktadır.',
  description_en = 'The Konak Apartment, with a construction area of 3,900 m², rises on Tünek Street in Göztepe, one of İstanbul''s most desirable neighborhoods. The project consists of 24 apartments of 3+1 layout and stands out with Göztepe''s central location and transportation advantages.',
  description_ar = 'يرتفع أبارتمان كوناك بمساحة بناء 3.900 م² في شارع تونيك بجوزتيبه، أحد أرقى أحياء إسطنبول. يتكون المشروع من 24 شقة من نوع 3+1، ويبرز بموقعه المركزي في جوزتيبه ومزاياه للمواصلات.',
  description_de = 'Das Konak Apartment mit 3.900 m² Baufläche erhebt sich in der Tünek Straße in Göztepe, einem der begehrtesten Viertel Istanbuls. Das Projekt umfasst 24 Wohnungen im 3+1 Layout und besticht durch die zentrale Lage von Göztepe und seine Verkehrsvorteile.',
  cat = 'İstanbul',
  loc = 'Göztepe / İstanbul',
  city_key = 'tr-ib',
  district = 'Kadıköy',
  area = '3.900 m²',
  concept = 'Kentsel Dönüşüm & Kaliteli Yaşam',
  is_urban_renewal = 1,
  features = '[{"icon":"fa-elevator","title_tr":"Asansör","sub_tr":"Panoramik veya standart asansör","title_en":"Elevator","sub_en":"Panoramic or standard elevator","title_ar":"مصعد","sub_ar":"بانورامي أو عادي"},{"icon":"fa-square-parking","title_tr":"Kapalı Otopark","sub_tr":"Bağımsız bölümlere ayrılmış yer","title_en":"Indoor Parking","sub_en":"Dedicated space per unit","title_ar":"موقف مغلق","sub_ar":"مكان مخصص لكل وحدة"},{"icon":"fa-shield-halved","title_tr":"7/24 Güvenlik","sub_tr":"Kamera ve kontrollü giriş","title_en":"24/7 Security","sub_en":"CCTV and controlled access","title_ar":"أمن 24/7","sub_ar":"كاميرات ودخول مُدار"},{"icon":"fa-location-dot","title_tr":"Göztepe Konumu","sub_tr":"Tünek Sokak, prestijli semt","title_en":"Göztepe Location","sub_en":"Tünek Street, prestigious neighborhood","title_ar":"موقع جوزتيبه","sub_ar":"شارع تونيك، حي راقٍ"},{"icon":"fa-solar-panel","title_tr":"Enerji Verimliliği","sub_tr":"Yalıtım ve tasarruflu sistemler","title_en":"Energy Efficiency","sub_en":"Insulation and efficient systems","title_ar":"كفاءة الطاقة","sub_ar":"عزل وأنظمة موفرة"},{"icon":"fa-chart-line","title_tr":"Yatırım Değeri","sub_tr":"Bölgede değer artışı","title_en":"Investment Value","sub_en":"Value growth in the area","title_ar":"قيمة استثمارية","sub_ar":"نمو القيمة في المنطقة"},{"icon":"fa-bed","title_tr":"Yüksek Konfor","sub_tr":"Otel standardında yaşam","title_en":"High Comfort","sub_en":"Hotel-standard living","title_ar":"راحة عالية","sub_ar":"معيشة بمستوى فندقي"},{"icon":"fa-star","title_tr":"Prestij","sub_tr":"Sıra dışı mimari ve konfor","title_en":"Prestige","sub_en":"Distinctive architecture and comfort","title_ar":"هيبة","sub_ar":"عمارة مميزة وراحة"}]'
WHERE slug = 'konak-apartmani';

-- ================================================================
-- 3. BEGONVİL APARTMANI – güncelleme
-- ================================================================
UPDATE projects SET
  title_tr = 'Begonvil Apartmanı',
  title_en = 'Begonvil Apartmanı',
  title_ar = 'أبارتمان بيغونفيل',
  title_de = 'Begonvil Apartmanı',
  subtitle_tr = '52 Adet 3+1 · Erenköy / İstanbul · 12 Kat',
  subtitle_en = '52 Units 3+1 · Erenköy / İstanbul · 12 Floors',
  subtitle_ar = '52 وحدة 3+1 · إيرينكوي / إسطنبول · 12 طابقاً',
  subtitle_de = '52 Wohnungen 3+1 · Erenköy / İstanbul · 12 Stockwerke',
  description_tr = '13.000 m² inşaat alanına sahip 12 katlı Begonvil Apartmanı, İstanbul''un Erenköy semtinde hayata geçirilmektedir. 52 adet 3+1 daireden oluşan proje; basketbol sahası ve çocuk oyun parkı ile sosyal yaşam alanları, -2 ve -1. katlardaki geniş otopark kapasitesiyle tamamlanmaktadır.',
  description_en = 'The 12-storey Begonvil Apartment, with a construction area of 13,000 m², is being developed in the Erenköy district of İstanbul. The project consists of 52 apartments of 3+1 layout and is complemented by social living areas including a basketball court and children''s playground, as well as ample parking capacity on the -2nd and -1st floors.',
  description_ar = 'يتميز مبنى أبارتمان بيغونفيل المؤلف من 12 طابقاً بمساحة بناء 13.000 م²، ويتم تطويره في منطقة إيرينكوي بإسطنبول. يتكون المشروع من 52 شقة من نوع 3+1، ويضم مناطق معيشة اجتماعية تشمل ملعب كرة السلة وملعب الأطفال، فضلاً عن طاقة استيعابية واسعة لمواقف السيارات في الطابق -2 والطابق -1.',
  description_de = 'Das 12-stöckige Begonvil Apartment mit 13.000 m² Baufläche wird im Stadtteil Erenköy in İstanbul entwickelt. Das Projekt umfasst 52 Wohnungen im 3+1 Layout und wird durch Sozialräume einschließlich Basketballplatz und Kinderspielplatz sowie großzügige Parkkapazität im -2. und -1. Untergeschoss ergänzt.',
  cat = 'İstanbul',
  loc = 'Erenköy / İstanbul',
  city_key = 'tr-ib',
  district = 'Kadıköy',
  area = '13.000 m²',
  concept = 'Kentsel Dönüşüm & Sosyal Yaşam',
  is_urban_renewal = 1,
  features = '[{"icon":"fa-square-parking","title_tr":"Çift Katlı Otopark","sub_tr":"-2 ve -1. katlarda geniş otopark","title_en":"Double-Level Parking","sub_en":"Spacious parking on -2 and -1 floors","title_ar":"موقف متعدد الطوابق","sub_ar":"موقف واسع في الطابق -2 و-1"},{"icon":"fa-basketball","title_tr":"Basketbol Sahası","sub_tr":"Site içi basketbol alanı","title_en":"Basketball Court","sub_en":"On-site basketball court","title_ar":"ملعب كرة السلة","sub_ar":"ملعب كرة السلة داخل الموقع"},{"icon":"fa-child-reaching","title_tr":"Çocuk Oyun Parkı","sub_tr":"Güvenli oyun alanı","title_en":"Children''s Playground","sub_en":"Safe play area","title_ar":"ملعب أطفال","sub_ar":"منطقة لعب آمنة"},{"icon":"fa-elevator","title_tr":"Asansör","sub_tr":"Panoramik veya standart asansör","title_en":"Elevator","sub_en":"Panoramic or standard elevator","title_ar":"مصعد","sub_ar":"بانورامي أو عادي"},{"icon":"fa-shield-halved","title_tr":"7/24 Güvenlik","sub_tr":"Kamera ve kontrollü giriş","title_en":"24/7 Security","sub_en":"CCTV and controlled access","title_ar":"أمن 24/7","sub_ar":"كاميرات ودخول مُدار"},{"icon":"fa-solar-panel","title_tr":"Enerji Verimliliği","sub_tr":"Yalıtım ve tasarruflu sistemler","title_en":"Energy Efficiency","sub_en":"Insulation and efficient systems","title_ar":"كفاءة الطاقة","sub_ar":"عزل وأنظمة موفرة"},{"icon":"fa-chart-line","title_tr":"Yatırım Değeri","sub_tr":"Bölgede değer artışı","title_en":"Investment Value","sub_en":"Value growth in the area","title_ar":"قيمة استثمارية","sub_ar":"نمو القيمة في المنطقة"},{"icon":"fa-location-dot","title_tr":"Erenköy Konumu","sub_tr":"İstanbul''un köklü semtinde","title_en":"Erenköy Location","sub_en":"In Istanbul''s established district","title_ar":"موقع إيرينكوي","sub_ar":"في حي راسخ من إسطنبول"}]'
WHERE slug = 'buyapi-begonvil-apartmani';

-- ================================================================
-- 4. ŞEHZADE APARTMANI – yeni ekleme (slug: sehzade-apartmani)
-- ================================================================
INSERT INTO projects (
  slug, title_tr, title_en, title_ar, title_de,
  subtitle_tr, subtitle_en, subtitle_ar, subtitle_de,
  description_tr, description_en, description_ar, description_de,
  cat, loc, city_key, district, type, status,
  is_new, is_urban_renewal, cover_image,
  area, concept, delivery, is_featured, is_active, sort_order,
  seo_title, seo_desc, seo_keywords, features
) VALUES (
  'sehzade-apartmani',
  'Şehzade Apartmanı', 'Şehzade Apartmanı', 'أبارتمان شهزاده', 'Şehzade Apartmanı',
  '22 Adet 3+1 · Erenköy / İstanbul',
  '22 Units 3+1 · Erenköy / İstanbul',
  '22 وحدة 3+1 · إيرينكوي / إسطنبول',
  '22 Wohnungen 3+1 · Erenköy / İstanbul',
  '4.000 m² inşaat alanına sahip Şehzade Apartmanı, İstanbul''un köklü semtlerinden Erenköy''de konumlanan seçkin bir konut projesidir. 22 adet 3+1 daireden oluşan proje; açık ve kapalı otopark imkânları ile sakinlerine konforlu bir yaşam sunmaktadır.',
  'The Şehzade Apartment, with a construction area of 4,000 m², is a prestigious residential project located in Erenköy, one of İstanbul''s most established neighborhoods. The project consists of 22 apartments of 3+1 layout and offers residents a comfortable lifestyle with open and covered parking facilities.',
  'أبارتمان شهزاده بمساحة بناء 4.000 م²، مشروع سكني راقٍ يقع في إيرينكوي، أحد أعرق أحياء إسطنبول. يتألف المشروع من 22 شقة من نوع 3+1، ويوفر لسكانه أسلوب حياة مريح مع مواقف سيارات مفتوحة ومغطاة.',
  'Das Şehzade Apartment mit 4.000 m² Baufläche ist ein exklusives Wohnprojekt in Erenköy, einem der etabliertesten Viertel Istanbuls. Das Projekt umfasst 22 Wohnungen im 3+1 Layout und bietet den Bewohnern mit offenen und überdachten Parkplätzen einen komfortablen Lebensstil.',
  'İstanbul', 'Erenköy / İstanbul', 'tr-ib', 'Kadıköy', 'konut', 'tamamlanan',
  0, 1, '',
  '4.000 m²', 'Kentsel Dönüşüm & Konforlu Yaşam', '', 0, 1, 50,
  'Şehzade Apartmanı | BUYAPI', 'Erenköy / İstanbul''da 22 adet 3+1 daireden oluşan kentsel dönüşüm projesi.', '',
  '[{"icon":"fa-square-parking","title_tr":"Açık & Kapalı Otopark","sub_tr":"Her sakine özel park alanı","title_en":"Open & Covered Parking","sub_en":"Dedicated parking per resident","title_ar":"موقف مفتوح ومغطى","sub_ar":"موقف مخصص لكل ساكن"},{"icon":"fa-elevator","title_tr":"Asansör","sub_tr":"Panoramik veya standart asansör","title_en":"Elevator","sub_en":"Panoramic or standard elevator","title_ar":"مصعد","sub_ar":"بانورامي أو عادي"},{"icon":"fa-shield-halved","title_tr":"7/24 Güvenlik","sub_tr":"Kamera ve kontrollü giriş","title_en":"24/7 Security","sub_en":"CCTV and controlled access","title_ar":"أمن 24/7","sub_ar":"كاميرات ودخول مُدار"},{"icon":"fa-location-dot","title_tr":"Erenköy Konumu","sub_tr":"İstanbul''un köklü semtinde","title_en":"Erenköy Location","sub_en":"In Istanbul''s established district","title_ar":"موقع إيرينكوي","sub_ar":"في حي راسخ من إسطنبول"},{"icon":"fa-solar-panel","title_tr":"Enerji Verimliliği","sub_tr":"Yalıtım ve tasarruflu sistemler","title_en":"Energy Efficiency","sub_en":"Insulation and efficient systems","title_ar":"كفاءة الطاقة","sub_ar":"عزل وأنظمة موفرة"},{"icon":"fa-chart-line","title_tr":"Yatırım Değeri","sub_tr":"Bölgede değer artışı","title_en":"Investment Value","sub_en":"Value growth in the area","title_ar":"قيمة استثمارية","sub_ar":"نمو القيمة في المنطقة"},{"icon":"fa-bed","title_tr":"Yüksek Konfor","sub_tr":"Otel standardında yaşam","title_en":"High Comfort","sub_en":"Hotel-standard living","title_ar":"راحة عالية","sub_ar":"معيشة بمستوى فندقي"},{"icon":"fa-star","title_tr":"Prestij","sub_tr":"Sıra dışı mimari ve konfor","title_en":"Prestige","sub_en":"Distinctive architecture and comfort","title_ar":"هيبة","sub_ar":"عمارة مميزة وراحة"}]'
) ON DUPLICATE KEY UPDATE
  title_tr = VALUES(title_tr), title_en = VALUES(title_en),
  title_ar = VALUES(title_ar), title_de = VALUES(title_de),
  subtitle_tr = VALUES(subtitle_tr), subtitle_en = VALUES(subtitle_en),
  subtitle_ar = VALUES(subtitle_ar), subtitle_de = VALUES(subtitle_de),
  description_tr = VALUES(description_tr), description_en = VALUES(description_en),
  description_ar = VALUES(description_ar), description_de = VALUES(description_de),
  cat = VALUES(cat), loc = VALUES(loc), city_key = VALUES(city_key), district = VALUES(district),
  area = VALUES(area), concept = VALUES(concept), is_urban_renewal = VALUES(is_urban_renewal),
  features = VALUES(features), is_active = VALUES(is_active);

-- ================================================================
-- 5. UĞURLAR APARTMANI – yeni ekleme (slug: ugurlar-apartmani)
-- ================================================================
INSERT INTO projects (
  slug, title_tr, title_en, title_ar, title_de,
  subtitle_tr, subtitle_en, subtitle_ar, subtitle_de,
  description_tr, description_en, description_ar, description_de,
  cat, loc, city_key, district, type, status,
  is_new, is_urban_renewal, cover_image,
  area, concept, delivery, is_featured, is_active, sort_order,
  seo_title, seo_desc, seo_keywords, features
) VALUES (
  'ugurlar-apartmani',
  'Uğurlar Apartmanı', 'Uğurlar Apartmanı', 'أبارتمان أوغورلار', 'Uğurlar Apartmanı',
  '30 Adet 3+1 · Erenköy / İstanbul · Peyzajlı Site',
  '30 Units 3+1 · Erenköy / İstanbul · Landscaped Complex',
  '30 وحدة 3+1 · إيرينكوي / إسطنبول · مجمع بمناظر طبيعية',
  '30 Wohnungen 3+1 · Erenköy / İstanbul · Parkanlage',
  '5.700 m² inşaat alanına sahip Uğurlar Apartmanı, İstanbul''un Erenköy semtinde hayata geçirilen kapsamlı bir konut projesidir. 30 adet 3+1 daireden oluşan proje; açık ve kapalı otopark, ortak peyzaj alanı, çocuk oyun alanı ve basketbol sahası ile sosyal yaşamı ön planda tutuyor.',
  'The Uğurlar Apartment, with a construction area of 5,700 m², is a comprehensive residential project developed in the Erenköy district of İstanbul. The project consists of 30 apartments of 3+1 layout and prioritizes social life with open and covered parking, a shared landscaped area, a children''s playground, and a basketball court.',
  'أبارتمان أوغورلار بمساحة بناء 5.700 م²، مشروع سكني متكامل يتم تطويره في منطقة إيرينكوي بإسطنبول. يتألف المشروع من 30 شقة من نوع 3+1، ويضع الحياة الاجتماعية في صدارة أولوياته بفضل مواقف سيارات مفتوحة ومغطاة ومساحة مشتركة للمناظر الطبيعية وملعب أطفال وملعب كرة السلة.',
  'Das Uğurlar Apartment mit 5.700 m² Baufläche ist ein umfassendes Wohnprojekt im Stadtteil Erenköy in İstanbul. Das Projekt umfasst 30 Wohnungen im 3+1 Layout und stellt das soziale Leben mit offenen und überdachten Parkplätzen, einer gemeinsamen Parkanlage, einem Kinderspielplatz und einem Basketballplatz in den Vordergrund.',
  'İstanbul', 'Erenköy / İstanbul', 'tr-ib', 'Kadıköy', 'konut', 'tamamlanan',
  0, 1, '',
  '5.700 m²', 'Kentsel Dönüşüm & Sosyal Yaşam Alanları', '', 0, 1, 51,
  'Uğurlar Apartmanı | BUYAPI', 'Erenköy / İstanbul''da 30 adet 3+1 daireden oluşan kentsel dönüşüm projesi.', '',
  '[{"icon":"fa-square-parking","title_tr":"Açık & Kapalı Otopark","sub_tr":"Her sakine özel park alanı","title_en":"Open & Covered Parking","sub_en":"Dedicated parking per resident","title_ar":"موقف مفتوح ومغطى","sub_ar":"موقف مخصص لكل ساكن"},{"icon":"fa-tree","title_tr":"Ortak Peyzaj Alanı","sub_tr":"Yeşil donatılı yaşam alanı","title_en":"Shared Landscaped Area","sub_en":"Green communal living space","title_ar":"مساحة مشتركة للمناظر الطبيعية","sub_ar":"مساحة معيشة خضراء مشتركة"},{"icon":"fa-child-reaching","title_tr":"Çocuk Oyun Alanı","sub_tr":"Güvenli oyun parkı","title_en":"Children''s Playground","sub_en":"Safe play area","title_ar":"ملعب أطفال","sub_ar":"منطقة لعب آمنة"},{"icon":"fa-basketball","title_tr":"Basketbol Sahası","sub_tr":"Site içi basketbol alanı","title_en":"Basketball Court","sub_en":"On-site basketball court","title_ar":"ملعب كرة السلة","sub_ar":"ملعب كرة السلة داخل الموقع"},{"icon":"fa-elevator","title_tr":"Asansör","sub_tr":"Panoramik veya standart asansör","title_en":"Elevator","sub_en":"Panoramic or standard elevator","title_ar":"مصعد","sub_ar":"بانورامي أو عادي"},{"icon":"fa-shield-halved","title_tr":"7/24 Güvenlik","sub_tr":"Kamera ve kontrollü giriş","title_en":"24/7 Security","sub_en":"CCTV and controlled access","title_ar":"أمن 24/7","sub_ar":"كاميرات ودخول مُدار"},{"icon":"fa-solar-panel","title_tr":"Enerji Verimliliği","sub_tr":"Yalıtım ve tasarruflu sistemler","title_en":"Energy Efficiency","sub_en":"Insulation and efficient systems","title_ar":"كفاءة الطاقة","sub_ar":"عزل وأنظمة موفرة"},{"icon":"fa-chart-line","title_tr":"Yatırım Değeri","sub_tr":"Bölgede değer artışı","title_en":"Investment Value","sub_en":"Value growth in the area","title_ar":"قيمة استثمارية","sub_ar":"نمو القيمة في المنطقة"}]'
) ON DUPLICATE KEY UPDATE
  title_tr = VALUES(title_tr), title_en = VALUES(title_en),
  title_ar = VALUES(title_ar), title_de = VALUES(title_de),
  subtitle_tr = VALUES(subtitle_tr), subtitle_en = VALUES(subtitle_en),
  subtitle_ar = VALUES(subtitle_ar), subtitle_de = VALUES(subtitle_de),
  description_tr = VALUES(description_tr), description_en = VALUES(description_en),
  description_ar = VALUES(description_ar), description_de = VALUES(description_de),
  cat = VALUES(cat), loc = VALUES(loc), city_key = VALUES(city_key), district = VALUES(district),
  area = VALUES(area), concept = VALUES(concept), is_urban_renewal = VALUES(is_urban_renewal),
  features = VALUES(features), is_active = VALUES(is_active);
