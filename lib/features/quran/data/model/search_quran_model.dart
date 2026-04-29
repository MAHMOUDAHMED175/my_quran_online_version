import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/search_quran_entity.dart';

part 'search_quran_model.freezed.dart';
part 'search_quran_model.g.dart';

@freezed
class SearchQuranModel with _$SearchQuranModel {
  const factory SearchQuranModel({required List<String> result}) =
      _SearchQuranModel;

  factory SearchQuranModel.fromJson(Map<String, dynamic> json) =>
      _$SearchQuranModelFromJson(json);

  const SearchQuranModel._();

  SearchQuranEntity toEntity() {
    final List<SearchAyahEntity> entities = [];
    final regex = RegExp(
      r'﴿(?<ayahText>.*?)﴾\s*\[(?<surahName>.*?):\s*(?<ayahNumber>\d+)\]'
      r'.*?'
      r'﴿(?<tafsirText>.*?)﴾\s*\[(?<surahIndex>\d+):(?<ayahIndex>\d+)\]',
      dotAll: true,
    );

    for (var item in result) {
      try {
        final match = regex.firstMatch(item);
        if (match != null) {
          entities.add(
            SearchAyahEntity(
              ayahText: match.namedGroup('ayahText')?.trim() ?? '',
              surahName: match.namedGroup('surahName')?.trim() ?? '',
              ayahNumber: int.parse(match.namedGroup('ayahNumber') ?? '0'),
              tafsirText: match.namedGroup('tafsirText')?.trim() ?? '',
              surahIndex: int.parse(match.namedGroup('surahIndex') ?? '0'),
              ayahIndex: int.parse(match.namedGroup('ayahIndex') ?? '0'),
            ),
          );
        }
      } catch (e) {
        // Skip invalid items
      }
    }

    return SearchQuranEntity(results: entities);
  }
}
