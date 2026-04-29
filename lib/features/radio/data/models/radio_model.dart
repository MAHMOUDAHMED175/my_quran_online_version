import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/radio_entity.dart';

part 'radio_model.freezed.dart';
part 'radio_model.g.dart';

@freezed
class RadioModel with _$RadioModel {
  const factory RadioModel({
    required int? id,
    required String? name,
    required String? url,
    required String? img,
  }) = _RadioModel;

  factory RadioModel.fromJson(Map<String, dynamic> json) =>
      _$RadioModelFromJson(json);

  const RadioModel._();

  RadioEntity toEntity() {
    return RadioEntity(
      id: id ?? 0,
      name: name ?? '',
      url: url ?? '',
      img: img ?? '',
    );
  }
}

@freezed
class RadioResponseModel with _$RadioResponseModel {
  const factory RadioResponseModel({required List<RadioModel>? radios}) =
      _RadioResponseModel;

  factory RadioResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RadioResponseModelFromJson(json);
}
