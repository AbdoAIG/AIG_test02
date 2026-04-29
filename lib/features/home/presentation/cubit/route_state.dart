part of 'route_cubit.dart';

class RouteState extends Equatable {
  final LocationModel? origin;
  final LocationModel? destination;
  final List<RouteModel> routes;
  final RouteModel? selectedRoute;
  final bool isLoading;
  final String? error;

  const RouteState({
    this.origin,
    this.destination,
    this.routes = const [],
    this.selectedRoute,
    this.isLoading = false,
    this.error,
  });

  bool get hasOriginAndDestination => origin != null && destination != null;
  bool get hasRoutes => routes.isNotEmpty;
  bool get hasError => error != null;

  RouteState copyWith({
    LocationModel? origin,
    LocationModel? destination,
    List<RouteModel>? routes,
    RouteModel? selectedRoute,
    bool? isLoading,
    String? error,
  }) {
    return RouteState(
      origin: origin ?? this.origin,
      destination: destination ?? this.destination,
      routes: routes ?? this.routes,
      selectedRoute: selectedRoute ?? this.selectedRoute,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        origin,
        destination,
        routes,
        selectedRoute,
        isLoading,
        error,
      ];
}
