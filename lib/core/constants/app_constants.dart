class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'وصالني';
  static const String appNameEn = 'Wasalny';
  static const String appVersion = '1.0.0';

  // Supported Cities
  static const List<String> supportedCities = [
    'القاهرة',
    'الإسكندرية',
    'الجيزة',
    'أسيوط',
    'المنصورة',
    'طنطا',
    'الفيوم',
    'أسوان',
    'الأقصر',
    'السويس',
  ];

  // Transportation Types
  static const Map<String, String> transportTypesAr = {
    'microbus': 'ميكروباص',
    'bus': 'أتوبيس',
    'metro': 'مترو',
    'tram': 'ترام',
    'tuk-tuk': 'توكتوك',
    'walking': 'مشياً',
  };

  // Default Values
  static const double defaultMapZoom = 14.0;
  static const double minMapZoom = 10.0;
  static const double maxMapZoom = 18.0;

  // Egypt Coordinates (Cairo Center)
  static const double egyptCenterLat = 30.0444;
  static const double egyptCenterLng = 31.2357;

  // Cairo Bounds
  static const double cairoNorthLat = 30.15;
  static const double cairoSouthLat = 29.85;
  static const double cairoWestLng = 31.0;
  static const double cairoEastLng = 31.6;

  // Alexandria Bounds
  static const double alexNorthLat = 31.35;
  static const double alexSouthLat = 31.05;
  static const double alexWestLng = 29.8;
  static const double alexEastLng = 30.15;

  // API Keys (Should be in .env file for production)
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration locationUpdateInterval = Duration(seconds: 5);

  // Pagination
  static const int defaultPageSize = 20;

  // Validation
  static const int minSearchQueryLength = 2;
  static const int maxSearchQueryLength = 100;

  // Offline
  static const String offlineMapBox = 'offline_maps';
  static const String offlineRoutesBox = 'offline_routes';
  static const String favoritesBox = 'favorites';
  static const String recentSearchesBox = 'recent_searches';
}
