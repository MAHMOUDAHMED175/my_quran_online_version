// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'radio_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RadioModelImpl _$$RadioModelImplFromJson(Map<String, dynamic> json) =>
    _$RadioModelImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      url: json['url'] as String?,
      img: json['img'] as String?,
    );

Map<String, dynamic> _$$RadioModelImplToJson(_$RadioModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'img': instance.img,
    };

_$RadioResponseModelImpl _$$RadioResponseModelImplFromJson(
  Map<String, dynamic> json,
) => _$RadioResponseModelImpl(
  radios: (json['radios'] as List<dynamic>?)
      ?.map((e) => RadioModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$RadioResponseModelImplToJson(
  _$RadioResponseModelImpl instance,
) => <String, dynamic>{'radios': instance.radios};
