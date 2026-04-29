import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:wasalny/features/home/data/models/location_model.dart';
import 'package:wasalny/features/home/data/models/route_model.dart';

part 'route_state.dart';

class RouteCubit extends Cubit<RouteState> {
  RouteCubit() : super(const RouteState());

  void setOrigin(LocationModel? location) {
    emit(state.copyWith(origin: location));
  }

  void setDestination(LocationModel? location) {
    emit(state.copyWith(destination: location));
  }

  void swapLocations() {
    final temp = state.origin;
    emit(state.copyWith(
      origin: state.destination,
      destination: temp,
    ));
  }

  void clearLocations() {
    emit(state.copyWith(
      origin: null,
      destination: null,
      routes: [],
      selectedRoute: null,
    ));
  }

  Future<void> searchRoutes() async {
    if (state.origin == null || state.destination == null) return;

    emit(state.copyWith(isLoading: true, error: null));

    try {
      // Simulate API call - in real app, this would call the backend
      await Future.delayed(const Duration(seconds: 1));

      final routes = _getMockRoutes();

      emit(state.copyWith(
        isLoading: false,
        routes: routes,
        selectedRoute: routes.isNotEmpty ? routes.first : null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  void selectRoute(RouteModel route) {
    emit(state.copyWith(selectedRoute: route));
  }

  List<RouteModel> _getMockRoutes() {
    return [
      RouteModel(
        id: 'route_1',
        nameAr: 'ميكروباص خط 15',
        type: TransportType.microbus,
        lineNumber: '15',
        startName: state.origin?.nameAr ?? '',
        endName: state.destination?.nameAr ?? '',
        fare: 5.0,
        estimatedMinutesMin: 15,
        estimatedMinutesMax: 20,
        transfers: 0,
        walkingMinutes: 5,
        reliabilityScore: 4.2,
        operatingHoursStart: '06:00',
        operatingHoursEnd: '23:00',
        areasPassed: ['محطة ترام الرمل', 'شارع أبو قير', 'سيدي جابر'],
        boardingInstructions: 'ابحث عن الميكروباص الأبيض أمام المحطة',
        dropOffInstructions: 'انزل عند المحطة الرئيسية',
      ),
      RouteModel(
        id: 'route_2',
        nameAr: 'أتوبيس + ميكروباص',
        type: TransportType.bus,
        lineNumber: '25',
        startName: state.origin?.nameAr ?? '',
        endName: state.destination?.nameAr ?? '',
        fare: 8.0,
        estimatedMinutesMin: 30,
        estimatedMinutesMax: 40,
        transfers: 1,
        walkingMinutes: 10,
        reliabilityScore: 3.8,
        operatingHoursStart: '05:30',
        operatingHoursEnd: '22:00',
        areasPassed: ['المنشية', 'محطة الرمل', 'كامب شيزار'],
        boardingInstructions: 'صعد الأتوبيس من المحطة الرئيسية',
        dropOffInstructions: 'تحويل إلى ميكروباص عند كامب شيزار',
      ),
      RouteModel(
        id: 'route_3',
        nameAr: 'ترام + مشياً',
        type: TransportType.tram,
        lineNumber: '1',
        startName: state.origin?.nameAr ?? '',
        endName: state.destination?.nameAr ?? '',
        fare: 3.0,
        estimatedMinutesMin: 45,
        estimatedMinutesMax: 60,
        transfers: 0,
        walkingMinutes: 15,
        reliabilityScore: 3.5,
        operatingHoursStart: '06:00',
        operatingHoursEnd: '21:00',
        areasPassed: ['الرمل', 'سابا باشا', 'إبراهيمية'],
        boardingInstructions: 'محطة الترام الرئيسية',
        dropOffInstructions: 'انزل عند المحطة الأخيرة وامشي 15 دقيقة',
      ),
    ];
  }
}
