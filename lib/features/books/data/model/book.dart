import 'package:my_quran/features/books/domain/entity/book_entity.dart';

class BookModel {
  final String title;
  final String description;
  final String pdfUrl;

  BookModel({
    required this.title,
    required this.description,
    required this.pdfUrl,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final attachments = json['attachments'] as List?;
    final pdfUrl = (attachments != null && attachments.isNotEmpty)
        ? (attachments.first['url'] ?? '')
        : '';
    return BookModel(
      title: json['title'] ?? 'بدون عنوان',
      description: json['description'] ?? 'لا يوجد وصف',
      pdfUrl: pdfUrl,
    );
  }

  BookEntity toEntity() =>
      BookEntity(title: title, description: description, pdfUrl: pdfUrl);
}
