import '../../domain/entities/search_quran_entity.dart';

class SearchQuranModel {
  final List<SearchDataResultModel> results;

  SearchQuranModel({required this.results});

  factory SearchQuranModel.fromJson(Map<String, dynamic> json) {
    // Handling the nested structure: json['search']['results']
    final search = json['search'] as Map<String, dynamic>?;
    if (search == null) return SearchQuranModel(results: []);

    final resultsList = search['results'] as List<dynamic>?;
    if (resultsList == null) return SearchQuranModel(results: []);

    return SearchQuranModel(
      results: resultsList
          .map((e) => SearchDataResultModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  SearchQuranEntity toEntity() {
    return SearchQuranEntity(
      results: results.map((e) => e.toEntity()).toList(),
    );
  }
}

class SearchDataResultModel {
  final String verseKey;
  final String text;
  final String translation;

  SearchDataResultModel({
    required this.verseKey,
    required this.text,
    required this.translation,
  });

  factory SearchDataResultModel.fromJson(Map<String, dynamic> json) {
    final translations = json['translations'] as List<dynamic>?;
    String transText = '';
    if (translations != null && translations.isNotEmpty) {
      // Taking the first translation text and stripping HTML tags if any
      transText = (translations[0]['text'] as String? ?? '')
          .replaceAll(RegExp(r'<[^>]*>'), '');
    }

    return SearchDataResultModel(
      verseKey: json['verse_key'] as String? ?? '0:0',
      text: json['text'] as String? ?? '',
      translation: transText,
    );
  }

  SearchAyahEntity toEntity() {
    final parts = verseKey.split(':');
    final sIndex = int.tryParse(parts[0]) ?? 0;
    final aIndex = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;

    return SearchAyahEntity(
      ayahText: text,
      surahName: 'سورة $sIndex', // The UI will hopefully handle name lookup by index
      ayahNumber: aIndex,
      tafsirText: translation,
      surahIndex: sIndex,
      ayahIndex: aIndex,
    );
  }
}
