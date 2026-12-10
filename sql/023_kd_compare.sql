-- 023: Kentsel dönüşüm "Eski Yapı vs. BUYAPI" karşılaştırma tablosunun admin panelden yönetimi
-- Idempotent: tablo varsa dokunmaz, tohum verisi yalnızca tablo boşsa eklenir.

CREATE TABLE IF NOT EXISTS urban_renewal_compare (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  feature_tr  VARCHAR(255) NOT NULL DEFAULT '',
  feature_en  VARCHAR(255) NOT NULL DEFAULT '',
  feature_ar  VARCHAR(255) NOT NULL DEFAULT '',
  old_tr      TEXT NULL,
  old_en      TEXT NULL,
  old_ar      TEXT NULL,
  buyapi_tr   TEXT NULL,
  buyapi_en   TEXT NULL,
  buyapi_ar   TEXT NULL,
  sort_order  INT NOT NULL DEFAULT 0,
  is_active   TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (id),
  KEY idx_sort (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO urban_renewal_compare
  (feature_tr, feature_en, feature_ar, old_tr, old_en, old_ar, buyapi_tr, buyapi_en, buyapi_ar, sort_order, is_active)
SELECT * FROM (
  SELECT
    'Statik & Deprem Dayanımı' AS feature_tr,
    'Structural & Earthquake Resistance' AS feature_en,
    'الإنشاء ومقاومة الزلازل' AS feature_ar,
    'Yetersiz demir donatı, düşük sınıflı el yapımı beton, korozyon riski.' AS old_tr,
    'Insufficient reinforcement, low-grade hand-mixed concrete, corrosion risk.' AS old_en,
    'تسليح غير كافٍ، خرسانة يدوية منخفضة الجودة، وخطر التآكل.' AS old_ar,
    'C35/40 hazır beton, radye temel, sismik hesaplamalı A++ statik sistem.' AS buyapi_tr,
    'C35/40 ready-mix concrete, raft foundation, seismic-calculated A++ structural system.' AS buyapi_en,
    'خرسانة جاهزة C35/40، أساس حصيرة، ونظام إنشائي A++ محسوب زلزالياً.' AS buyapi_ar,
    1 AS sort_order, 1 AS is_active
  UNION ALL SELECT
    'Mülk Değeri & Prim', 'Property Value & Premium', 'قيمة العقار والزيادة',
    'Her yıl yıpranma payıyla reel değer kaybı, düşük kira getirisi.',
    'Real value loss each year through depreciation, low rental yield.',
    'خسارة قيمة حقيقية سنوية بسبب الاستهلاك، وعائد إيجار منخفض.',
    '%200 - %300 prim artışı, yüksek kira çarpanı ve lüks talep.',
    '200% - 300% premium increase, high rental multiplier and luxury demand.',
    'زيادة في القيمة بنسبة 200% - 300%، مضاعف إيجار مرتفع وطلب فاخر.',
    2, 1
  UNION ALL SELECT
    'Enerji Verimliliği & Faturalar', 'Energy Efficiency & Bills', 'كفاءة الطاقة والفواتير',
    'Yalıtımsız cephe, yüksek doğalgaz/elektrik faturaları, rutubet.',
    'Uninsulated façade, high gas/electricity bills, dampness.',
    'واجهة بدون عزل، فواتير غاز وكهرباء مرتفعة، ورطوبة.',
    'A Sınıfı Enerji Kimlik Belgesi, taş yünü mantolama ve %50 enerji tasarrufu.',
    'Class A Energy Performance Certificate, stone wool insulation and 50% energy savings.',
    'شهادة أداء طاقة من الفئة A، عزل بالصوف الصخري، وتوفير 50% من الطاقة.',
    3, 1
  UNION ALL SELECT
    'Otopark & Sosyal Donatı', 'Parking & Social Amenities', 'المواقف والمرافق الاجتماعية',
    'Sokak parkı çilesi, güvenlik zaafı, yeşil alansız sıkışık çevre.',
    'Street parking struggle, security gaps, cramped environment without green space.',
    'معاناة الوقوف في الشارع، ثغرات أمنية، وبيئة مزدحمة بلا مساحات خضراء.',
    'Kapalı/açık otopark, peyzaj düzenlemesi, kamera güvenlik sistemi.',
    'Indoor/outdoor parking, landscaping, camera security system.',
    'مواقف مغلقة ومفتوحة، تنسيق حدائق، ونظام مراقبة بالكاميرات.',
    4, 1
  UNION ALL SELECT
    'Akıllı Ev & Konfor', 'Smart Home & Comfort', 'المنزل الذكي والراحة',
    'Eski tesisatlar, sık arıza, yetersiz akustik ses yalıtımı.',
    'Old installations, frequent failures, insufficient acoustic insulation.',
    'تمديدات قديمة، أعطال متكررة، وعزل صوتي غير كافٍ.',
    'Akıllı ev altyapısı, 1. sınıf ses izolasyonu, modern mimari paftalar.',
    'Smart home infrastructure, first-class sound insulation, modern architectural drawings.',
    'بنية منزل ذكي، عزل صوتي من الدرجة الأولى، ومخططات معمارية حديثة.',
    5, 1
) AS seed
WHERE NOT EXISTS (SELECT 1 FROM urban_renewal_compare LIMIT 1);
