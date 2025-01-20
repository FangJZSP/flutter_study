// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jsonStack.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Stack<T> _$StackFromJson<T>(Map<String, dynamic> json) => Stack<T>(
      (json['length'] as num?)?.toInt() ?? 0,
      (json['list'] as List<dynamic>?)
              ?.map(_Converter<T>().fromJson)
              .toList() ??
          [],
    );

Map<String, dynamic> _$StackToJson<T>(Stack<T> instance) => <String, dynamic>{
      'list': instance.list.map(_Converter<T>().toJson).toList(),
      'length': instance.length,
    };

CustomResult _$CustomResultFromJson(Map<String, dynamic> json) => CustomResult(
      json['name'] as String,
      (json['size'] as num).toInt(),
    );

Map<String, dynamic> _$CustomResultToJson(CustomResult instance) =>
    <String, dynamic>{
      'name': instance.name,
      'size': instance.size,
    };
