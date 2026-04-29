import 'package:my_quran/features/articles/domain/entity/article_entity.dart';

class ArticleModel {
  final int id;
  final String title;
  final String description;
  final String pdfUrl;

  ArticleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.pdfUrl,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    final attachments = json['attachments'] as List?;
    final pdfUrl = (attachments != null && attachments.isNotEmpty)
        ? (attachments.first['url'] ?? '')
        : '';
    return ArticleModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'بدون عنوان',
      description: json['description'] ?? 'لا يوجد وصف',
      pdfUrl: pdfUrl,
    );
  }

  ArticleEntity toEntity() => ArticleEntity(
    id: id,
    title: title,
    description: description,
    pdfUrl: pdfUrl,
  );
}
