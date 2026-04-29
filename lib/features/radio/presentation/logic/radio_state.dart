import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/radio_entity.dart';

part 'radio_state.freezed.dart';

@freezed
class RadioState with _$RadioState {
  const factory RadioState.initial() = _Initial;
  const factory RadioState.loading() = _Loading;
  const factory RadioState.success({
    required List<RadioEntity> radios,
    RadioEntity? currentRadio,
    @Default(false) bool isPlaying,
  }) = RadioSuccessState;
  const factory RadioState.error(String message) = _Error;
}
