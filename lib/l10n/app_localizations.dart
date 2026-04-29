import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  // App
  String get appName => _getLocalizedValue(
        ar: 'وصالني',
        en: 'Wasalny',
      );

  String get tagline => _getLocalizedValue(
        ar: 'وصلّك لأي مكان في مصر',
        en: 'Get anywhere in Egypt',
      );

  // Home
  String get home => _getLocalizedValue(ar: 'الرئيسية', en: 'Home');
  String get map => _getLocalizedValue(ar: 'الخريطة', en: 'Map');
  String get favorites => _getLocalizedValue(ar: 'المفضلة', en: 'Favorites');
  String get settings => _getLocalizedValue(ar: 'الإعدادات', en: 'Settings');

  // Search
  String get whereFrom => _getLocalizedValue(ar: 'من أين؟', en: 'From where?');
  String get whereTo => _getLocalizedValue(ar: 'إلى أين؟', en: 'To where?');
  String get searchPlaceholder =>
      _getLocalizedValue(ar: 'ابحث عن مكان...', en: 'Search for a place...');
  String get searchRoute => _getLocalizedValue(ar: 'ابحث عن طريق', en: 'Search route');
  String get searching => _getLocalizedValue(ar: 'جاري البحث...', en: 'Searching...');

  // Location
  String get currentLocation =>
      _getLocalizedValue(ar: 'موقعي الحالي', en: 'My location');
  String get selectFromMap =>
      _getLocalizedValue(ar: 'اختر من الخريطة', en: 'Select from map');
  String get tapToSelect =>
      _getLocalizedValue(ar: 'اضغط للاختيار', en: 'Tap to select');

  // Route
  String get availableRoutes =>
      _getLocalizedValue(ar: 'المسارات المتاحة', en: 'Available routes');
  String get routeDetails =>
      _getLocalizedValue(ar: 'تفاصيل المسار', en: 'Route details');
  String get viewDetails =>
      _getLocalizedValue(ar: 'عرض التفاصيل', en: 'View details');
  String get startJourney =>
      _getLocalizedValue(ar: 'ابدأ الرحلة', en: 'Start journey');
  String get journeySteps =>
      _getLocalizedValue(ar: 'خطوات الرحلة', en: 'Journey steps');
  String get fastest => _getLocalizedValue(ar: 'الأسرع', en: 'Fastest');
  String get cheapest => _getLocalizedValue(ar: 'الأرخص', en: 'Cheapest');
  String get direct => _getLocalizedValue(ar: 'مباشر', en: 'Direct');
  String get recommended =>
      _getLocalizedValue(ar: 'موصى به', en: 'Recommended');

  // Time & Cost
  String get duration => _getLocalizedValue(ar: 'المدة', en: 'Duration');
  String get fare => _getLocalizedValue(ar: 'الأجرة', en: 'Fare');
  String get transfers => _getLocalizedValue(ar: 'تحويلات', en: 'Transfers');
  String get minutes => _getLocalizedValue(ar: 'دقيقة', en: 'min');
  String get egp => _getLocalizedValue(ar: 'جنيه', en: 'EGP');

  // Transport
  String get microbus => _getLocalizedValue(ar: 'ميكروباص', en: 'Microbus');
  String get bus => _getLocalizedValue(ar: 'أتوبيس', en: 'Bus');
  String get metro => _getLocalizedValue(ar: 'مترو', en: 'Metro');
  String get tram => _getLocalizedValue(ar: 'ترام', en: 'Tram');
  String get tukTuk => _getLocalizedValue(ar: 'توكتوك', en: 'Tuk-tuk');
  String get walking => _getLocalizedValue(ar: 'مشياً', en: 'Walking');

  // Actions
  String get share => _getLocalizedValue(ar: 'مشاركة', en: 'Share');
  String get save => _getLocalizedValue(ar: 'حفظ', en: 'Save');
  String get cancel => _getLocalizedValue(ar: 'إلغاء', en: 'Cancel');
  String get confirm => _getLocalizedValue(ar: 'تأكيد', en: 'Confirm');
  String get delete => _getLocalizedValue(ar: 'حذف', en: 'Delete');
  String get clear => _getLocalizedValue(ar: 'مسح', en: 'Clear');

  // Errors
  String get noResults =>
      _getLocalizedValue(ar: 'لم يتم العثور على نتائج', en: 'No results found');
  String get locationError =>
      _getLocalizedValue(ar: 'تعذر تحديد موقعك', en: 'Could not get your location');
  String get networkError =>
      _getLocalizedValue(ar: 'خطأ في الاتصال', en: 'Network error');
  String get tryAgain =>
      _getLocalizedValue(ar: 'حاول مرة أخرى', en: 'Try again');

  // About
  String get about => _getLocalizedValue(ar: 'حول التطبيق', en: 'About');
  String get version => _getLocalizedValue(ar: 'الإصدار', en: 'Version');
  String get privacyPolicy =>
      _getLocalizedValue(ar: 'سياسة الخصوصية', en: 'Privacy Policy');
  String get termsOfService =>
      _getLocalizedValue(ar: 'شروط الاستخدام', en: 'Terms of Service');
  String get rateApp =>
      _getLocalizedValue(ar: 'قيم التطبيق', en: 'Rate the app');
  String get sendFeedback =>
      _getLocalizedValue(ar: 'أرسل ملاحظاتك', en: 'Send feedback');

  // Recent searches
  String get recentSearches =>
      _getLocalizedValue(ar: 'عمليات البحث الأخيرة', en: 'Recent searches');
  String get noRecentSearches =>
      _getLocalizedValue(ar: 'لا توجد عمليات بحث سابقة', en: 'No recent searches');

  // Favorites
  String get noFavorites =>
      _getLocalizedValue(ar: 'لا توجد أماكن محفوظة', en: 'No saved places');
  String get saveToFavorites =>
      _getLocalizedValue(ar: 'احفظ المسارات والأماكن المفضلة للوصول السريع',
          en: 'Save routes and places for quick access');

  String _getLocalizedValue({required String ar, required String en}) {
    return locale.languageCode == 'ar' ? ar : en;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ar', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
