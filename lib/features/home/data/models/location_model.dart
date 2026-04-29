import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationModel extends Equatable {
  final String id;
  final String nameAr;
  final String? nameEn;
  final double latitude;
  final double longitude;
  final String? address;
  final String? city;
  final String? area;
  final List<String>? landmarks;
  final String? type;
  final bool isFavorite;

  const LocationModel({
    required this.id,
    required this.nameAr,
    this.nameEn,
    required this.latitude,
    required this.longitude,
    this.address,
    this.city,
    this.area,
    this.landmarks,
    this.type,
    this.isFavorite = false,
  });

  LatLng get toLatLng => LatLng(latitude, longitude);

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: json['id'] ?? '',
      nameAr: json['name_ar'] ?? json['nameAr'] ?? '',
      nameEn: json['name_en'] ?? json['nameEn'],
      latitude: (json['latitude'] ?? json['lat'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? json['lng'] ?? 0).toDouble(),
      address: json['address'],
      city: json['city'],
      area: json['area'],
      landmarks: json['landmarks'] != null
          ? List<String>.from(json['landmarks'])
          : null,
      type: json['type'],
      isFavorite: json['is_favorite'] ?? json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_ar': nameAr,
      'name_en': nameEn,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'area': area,
      'landmarks': landmarks,
      'type': type,
      'is_favorite': isFavorite,
    };
  }

  LocationModel copyWith({
    String? id,
    String? nameAr,
    String? nameEn,
    double? latitude,
    double? longitude,
    String? address,
    String? city,
    String? area,
    List<String>? landmarks,
    String? type,
    bool? isFavorite,
  }) {
    return LocationModel(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      city: city ?? this.city,
      area: area ?? this.area,
      landmarks: landmarks ?? this.landmarks,
      type: type ?? this.type,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        nameAr,
        nameEn,
        latitude,
        longitude,
        address,
        city,
        area,
        landmarks,
        type,
        isFavorite,
      ];
}
