// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geo_country_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeoCountryModel _$GeoCountryModelFromJson(Map<String, dynamic> json) =>
    GeoCountryModel(
      (json['id'] as num?)?.toInt() ?? 0,
      json['name'] as String? ?? '',
      json['capital'] as String? ?? '',
      json['currency'] as String? ?? '',
      json['emoji'] as String? ?? '',
      json['iso2'] as String? ?? '',
      json['native'] as String? ?? '',
      json['phonecode'] as String? ?? '',
    );

Map<String, dynamic> _$GeoCountryModelToJson(GeoCountryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'iso2': instance.iso2,
      'phonecode': instance.phonecode,
      'capital': instance.capital,
      'currency': instance.currency,
      'native': instance.native,
      'emoji': instance.emoji,
    };
