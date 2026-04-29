# وصالني (Wasalny)

<div align="center">
  <img src="assets/icons/app_icon.png" alt="Wasalny Logo" width="120" height="120">

  <h3>دليل المواصلات العامة في مصر</h3>
  <p><strong>Get anywhere in Egypt using public transportation</strong></p>

  [![Flutter](https://img.shields.io/badge/Flutter-3.16+-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.2+-0175C2?style=for-the-badge&logo=dart)](https://dart.dev)
  [![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

</div>

---

## 📱 عن التطبيق

**وصالني** هو تطبيق موبايل يساعد المستخدمين على التنقل باستخدام المواصلات العامة في المدن المصرية. يوفر التطبيق:

- 🗺️ **بحث ذكي** عن المسارات بين أي موقعين
- 🚌 **دعم متعدد** للميكروباص، الأتوبيس، المترو، والترام
- 📍 **تحديد الموقع** التلقائي والبحث بالخريطة
- 🔊 **إدخال صوتي** للبحث بالصوت
- 📴 **وضع عدم الاتصال** لعرض المسارات المحفوظة
- ⭐ **المفضلة** لحفظ المسارات المتكررة

---

## 🚀 بدء الاستخدام

### المتطلبات

- Flutter SDK 3.16+
- Dart SDK 3.2+
- Android Studio / Xcode
- Google Maps API Key

### التثبيت

```bash
# استنساخ المشروع
git clone https://github.com/YOUR_USERNAME/wasalny.git
cd wasalny

# تثبيت التبعيات
flutter pub get

# تشغيل التطبيق
flutter run
```

### إعداد Google Maps

1. احصل على API Key من [Google Cloud Console](https://console.cloud.google.com)
2. فعّل APIs التالية:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API
   - Geocoding API
   - Directions API

3. أضف API Key في:
   - `android/app/src/main/AndroidManifest.xml`
   - `ios/Runner/Info.plist`

---

## 📂 هيكل المشروع

```
lib/
├── main.dart                 # نقطة الدخول
├── app_router.dart           # التنقل (GoRouter)
├── l10n/                     # الترجمات
│   └── app_localizations.dart
├── core/
│   ├── constants/            # الثوابت
│   ├── theme/                # التصميم
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── services/             # الخدمات
│       ├── location_service.dart
│       └── offline_storage_service.dart
└── features/
    └── home/
        ├── data/
        │   ├── models/       # نماذج البيانات
        │   ├── data_sources/
        │   └── repositories/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── use_cases/
        └── presentation/
            ├── cubit/        # إدارة الحالة
            ├── pages/        # الشاشات
            └── widgets/      # المكونات
```

---

## 🎨 التصميم

### الألوان

| اللون | الاستخدام |
|-------|-----------|
| 🟢 `#2E7D32` | اللون الرئيسي (أخضر مصري) |
| 🟠 `#FF6F00` | اللون الثانوي (كهرماني) |
| 🚐 `#FF9800` | الميكروباص |
| 🚌 `#4CAF50` | الأتوبيس |
| 🚇 `#2196F3` | المترو |
| 🚃 `#9C27B0` | الترام |

### الخط

- **Cairo** - خط عربي واضح وسهل القراءة

---

## 🔧 الميزات التقنية

| الميزة | التقنية |
|--------|---------|
| إدارة الحالة | Flutter BLoC |
| التنقل | GoRouter |
| الخرائط | Google Maps Flutter |
| التخزين المحلي | Hive |
| الموقع | Geolocator |
| الشبكة | Dio |
| الترجمة | intl + flutter_localizations |

---

## 📱 لقطات الشاشة

<div align="center">
  <table>
    <tr>
      <td><img src="screenshots/home.png" alt="Home" width="200"></td>
      <td><img src="screenshots/search.png" alt="Search" width="200"></td>
      <td><img src="screenshots/routes.png" alt="Routes" width="200"></td>
      <td><img src="screenshots/map.png" alt="Map" width="200"></td>
    </tr>
    <tr>
      <td align="center">الرئيسية</td>
      <td align="center">البحث</td>
      <td align="center">المسارات</td>
      <td align="center">الخريطة</td>
    </tr>
  </table>
</div>

---

## 🗺️ خارطة الطريق

- [x] تصميم واجهة المستخدم
- [x] نظام البحث عن المسارات
- [x] تكامل الخرائط
- [ ] البحث الصوتي
- [ ] التنقل المباشر
- [ ] بيانات المسارات الحقيقية
- [ ] دعم المزيد من المدن
- [ ] وضع عدم الاتصال الكامل

---

## 🤝 المساهمة

نرحب بمساهماتكم! يرجى:

1. Fork المشروع
2. إنشاء فرع جديد (`git checkout -b feature/AmazingFeature`)
3. Commit التغييرات (`git commit -m 'Add some AmazingFeature'`)
4. Push إلى الفرع (`git push origin feature/AmazingFeature`)
5. فتح Pull Request

---

## 📄 الترخيص

هذا المشروع مرخص تحت [MIT License](LICENSE).

---

## 📞 التواصل

- 📧 Email: support@wasalny.app
- 🌐 Website: https://wasalny.app
- 📱 Facebook: [@WasalnyApp](https://facebook.com/WasalnyApp)

---

<div align="center">
  <p>صنع بـ ❤️ لمصر</p>
</div>
