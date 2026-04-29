import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';

class KhotabModel {
  final String name;
  final String description;
  final String pdfUrl;

  KhotabModel({
    required this.name,
    required this.description,
    required this.pdfUrl,
  });

  factory KhotabModel.fromJson(Map<String, dynamic> json) {
    final attachments = json['attachments'] as List?;
    final pdfUrl = (attachments != null && attachments.isNotEmpty)
        ? (attachments.first['url'] ?? '')
        : '';
    return KhotabModel(
      name: json['title'] ?? 'بدون عنوان',
      description: json['description'] ?? 'لا يوجد وصف',
      pdfUrl: pdfUrl,
    );
  }

  KhotabEntity toEntity() =>
      KhotabEntity(name: name, description: description, pdfUrl: pdfUrl);
}
