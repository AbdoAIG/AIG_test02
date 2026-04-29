import 'package:go_router/go_router.dart';
import 'package:wasalny/features/home/presentation/pages/home_page.dart';
import 'package:wasalny/features/home/presentation/pages/route_details_page.dart';
import 'package:wasalny/features/home/presentation/pages/search_page.dart';
import 'package:wasalny/features/home/presentation/pages/map_view_page.dart';
import 'package:wasalny/features/home/presentation/pages/settings_page.dart';
import 'package:wasalny/features/home/presentation/pages/favorites_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) => const SearchPage(),
      ),
      GoRoute(
        path: '/route-details',
        name: 'routeDetails',
        builder: (context, state) => const RouteDetailsPage(),
      ),
      GoRoute(
        path: '/map-view',
        name: 'mapView',
        builder: (context, state) => const MapViewPage(),
      ),
      GoRoute(
        path: '/favorites',
        name: 'favorites',
        builder: (context, state) => const FavoritesPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
    ],
  );
}
