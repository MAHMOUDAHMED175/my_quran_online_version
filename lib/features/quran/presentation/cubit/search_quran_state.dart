import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/search_quran_entity.dart';

part 'search_quran_state.freezed.dart';

@freezed
class SearchQuranState with _$SearchQuranState {
  const factory SearchQuranState.initial() = _Initial;
  const factory SearchQuranState.loading() = _Loading;
  const factory SearchQuranState.success(SearchQuranEntity results) = _Success;
  const factory SearchQuranState.error(String message) = _Error;
}
