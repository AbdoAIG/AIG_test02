import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wasalny/features/home/data/models/stop_model.dart';

enum TransportType {
  microbus,
  bus,
  metro,
  tram,
  tukTuk,
  walking,
}

extension TransportTypeExtension on TransportType {
  String get nameAr {
    switch (this) {
      case TransportType.microbus:
        return 'ميكروباص';
      case TransportType.bus:
        return 'أتوبيس';
      case TransportType.metro:
        return 'مترو';
      case TransportType.tram:
        return 'ترام';
      case TransportType.tukTuk:
        return 'توكتوك';
      case TransportType.walking:
        return 'مشياً';
    }
  }

  String get icon {
    switch (this) {
      case TransportType.microbus:
        return '🚐';
      case TransportType.bus:
        return '🚌';
      case TransportType.metro:
        return '🚇';
      case TransportType.tram:
        return '🚃';
      case TransportType.tukTuk:
        return '🛺';
      case TransportType.walking:
        return '🚶';
    }
  }
}

class RouteModel extends Equatable {
  final String id;
  final String nameAr;
  final String? nameEn;
  final TransportType type;
  final String? lineNumber;
  final String? startName;
  final String? endName;
  final double? startLatitude;
  final double? startLongitude;
  final double? endLatitude;
  final double? endLongitude;
  final List<StopModel> stops;
  final List<LatLng> path;
  final double fare;
  final String currency;
  final int estimatedMinutesMin;
  final int estimatedMinutesMax;
  final int transfers;
  final int walkingMinutes;
  final double reliabilityScore;
  final String? operatingHoursStart;
  final String? operatingHoursEnd;
  final List<String>? areasPassed;
  final String? boardingInstructions;
  final String? dropOffInstructions;

  const RouteModel({
    required this.id,
    required this.nameAr,
    this.nameEn,
    required this.type,
    this.lineNumber,
    this.startName,
    this.endName,
    this.startLatitude,
    this.startLongitude,
    this.endLatitude,
    this.endLongitude,
    this.stops = const [],
    this.path = const [],
    this.fare = 0,
    this.currency = 'EGP',
    this.estimatedMinutesMin = 0,
    this.estimatedMinutesMax = 0,
    this.transfers = 0,
    this.walkingMinutes = 0,
    this.reliabilityScore = 0,
    this.operatingHoursStart,
    this.operatingHoursEnd,
    this.areasPassed,
    this.boardingInstructions,
    this.dropOffInstructions,
  });

  int get starRating {
    if (transfers == 0 && estimatedMinutesMax <= 30) return 5;
    if (transfers <= 1 && estimatedMinutesMax <= 45) return 4;
    if (transfers <= 2 && estimatedMinutesMax <= 60) return 3;
    if (transfers <= 3) return 2;
    return 1;
  }

  String get durationText {
    if (estimatedMinutesMin == estimatedMinutesMax) {
      return '$estimatedMinutesMin دقيقة';
    }
    return '$estimatedMinutesMin-$estimatedMinutesMax دقيقة';
  }

  String get fareText => '$fare جنيه';

  String get transferText {
    if (transfers == 0) return 'بدون تحويلات';
    if (transfers == 1) return 'تحويلة واحدة';
    return '$transfers تحويلات';
  }

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      id: json['id'] ?? '',
      nameAr: json['name_ar'] ?? json['nameAr'] ?? '',
      nameEn: json['name_en'] ?? json['nameEn'],
      type: TransportType.values.firstWhere(
        (e) => e.name == (json['type'] ?? 'microbus'),
        orElse: () => TransportType.microbus,
      ),
      lineNumber: json['line_number'] ?? json['lineNumber'],
      startName: json['start_name'] ?? json['startName'],
      endName: json['end_name'] ?? json['endName'],
      startLatitude: json['start_latitude']?.toDouble(),
      startLongitude: json['start_longitude']?.toDouble(),
      endLatitude: json['end_latitude']?.toDouble(),
      endLongitude: json['end_longitude']?.toDouble(),
      stops: json['stops'] != null
          ? (json['stops'] as List)
              .map((s) => StopModel.fromJson(s))
              .toList()
          : [],
      path: json['path'] != null
          ? (json['path'] as List)
              .map((p) => LatLng(
                    (p['latitude'] ?? p['lat'] ?? 0).toDouble(),
                    (p['longitude'] ?? p['lng'] ?? 0).toDouble(),
                  ))
              .toList()
          : [],
      fare: (json['fare'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'EGP',
      estimatedMinutesMin: json['estimated_minutes_min'] ??
          json['estimatedMinutesMin'] ??
          0,
      estimatedMinutesMax: json['estimated_minutes_max'] ??
          json['estimatedMinutesMax'] ??
          0,
      transfers: json['transfers'] ?? 0,
      walkingMinutes: json['walking_minutes'] ?? json['walkingMinutes'] ?? 0,
      reliabilityScore: (json['reliability_score'] ?? json['reliabilityScore'] ?? 0).toDouble(),
      operatingHoursStart: json['operating_hours_start'] ??
          json['operatingHoursStart'],
      operatingHoursEnd:
          json['operating_hours_end'] ?? json['operatingHoursEnd'],
      areasPassed: json['areas_passed'] != null
          ? List<String>.from(json['areas_passed'])
          : null,
      boardingInstructions: json['boarding_instructions'] ??
          json['boardingInstructions'],
      dropOffInstructions:
          json['drop_off_instructions'] ?? json['dropOffInstructions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'type': type.name,
      'line_number': lineNumber,
      'start_name': startName,
      'end_name': endName,
      'start_latitude': startLatitude,
      'start_longitude': startLongitude,
      'end_latitude': endLatitude,
      'end_longitude': endLongitude,
      'stops': stops.map((s) => s.toJson()).toList(),
      'path': path
          .map((p) => {'latitude': p.latitude, 'longitude': p.longitude})
          .toList(),
      'fare': fare,
      'currency': currency,
      'estimated_minutes_min': estimatedMinutesMin,
      'estimated_minutes_max': estimatedMinutesMax,
      'transfers': transfers,
      'walking_minutes': walkingMinutes,
      'reliability_score': reliabilityScore,
      'operating_hours_start': operatingHoursStart,
      'operating_hours_end': operatingHoursEnd,
      'areas_passed': areasPassed,
      'boarding_instructions': boardingInstructions,
      'drop_off_instructions': dropOffInstructions,
    };
  }

  @override
  List<Object?> get props => [
        id,
        nameAr,
        nameEn,
        type,
        lineNumber,
        startName,
        endName,
        startLatitude,
        startLongitude,
        endLatitude,
        endLongitude,
        stops,
        path,
        fare,
        currency,
        estimatedMinutesMin,
        estimatedMinutesMax,
        transfers,
        walkingMinutes,
        reliabilityScore,
        operatingHoursStart,
        operatingHoursEnd,
        areasPassed,
        boardingInstructions,
        dropOffInstructions,
      ];
}
