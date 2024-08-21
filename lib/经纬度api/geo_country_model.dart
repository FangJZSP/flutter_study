import 'package:json_annotation/json_annotation.dart';

part 'geo_country_model.g.dart';

@JsonSerializable()
class GeoCountryModel {
  @JsonKey(defaultValue: 0)
  int id;
  @JsonKey(defaultValue: '')
  String name;
  @JsonKey(defaultValue: '')
  String iso2;
  @JsonKey(defaultValue: '')
  String phonecode;
  @JsonKey(defaultValue: '')
  String capital;
  @JsonKey(defaultValue: '')
  String currency;
  @JsonKey(defaultValue: '')
  String native;
  @JsonKey(defaultValue: '')
  String emoji;

  GeoCountryModel(this.id, this.name, this.capital, this.currency, this.emoji,
      this.iso2, this.native, this.phonecode);

  factory GeoCountryModel.fromJson(Map<String, dynamic> json) =>
      _$GeoCountryModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GeoCountryModelToJson(this).cast<String, dynamic>();
}
