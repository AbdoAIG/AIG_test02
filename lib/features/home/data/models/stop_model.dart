import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class StopModel extends Equatable {
  final String id;
  final String nameAr;
  final String? nameEn;
  final double latitude;
  final double longitude;
  final int order;
  final String? landmark;
  final bool isMajorStop;
  final String? boardingInstructions;

  const StopModel({
    required this.id,
    required this.nameAr,
    this.nameEn,
    required this.latitude,
    required this.longitude,
    required this.order,
    this.landmark,
    this.isMajorStop = false,
    this.boardingInstructions,
  });

  LatLng get toLatLng => LatLng(latitude, longitude);

  factory StopModel.fromJson(Map<String, dynamic> json) {
    return StopModel(
      id: json['id'] ?? '',
      nameAr: json['name_ar'] ?? json['nameAr'] ?? '',
      nameEn: json['name_en'] ?? json['nameEn'],
      latitude: (json['latitude'] ?? json['lat'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? json['lng'] ?? 0).toDouble(),
      order: json['order'] ?? 0,
      landmark: json['landmark'],
      isMajorStop: json['is_major_stop'] ?? json['isMajorStop'] ?? false,
      boardingInstructions:
          json['boarding_instructions'] ?? json['boardingInstructions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'latitude': latitude,
      'longitude': longitude,
      'order': order,
      'landmark': landmark,
      'is_major_stop': isMajorStop,
      'boarding_instructions': boardingInstructions,
    };
  }

  @override
  List<Object?> get props => [
        id,
        nameAr,
        nameEn,
        latitude,
        longitude,
        order,
        landmark,
        isMajorStop,
        boardingInstructions,
      ];
}
