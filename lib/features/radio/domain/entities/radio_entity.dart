import 'package:equatable/equatable.dart';

class RadioEntity extends Equatable {
  final int id;
  final String name;
  final String url;
  final String img;

  const RadioEntity({
    required this.id,
    required this.name,
    required this.url,
    required this.img,
  });

  @override
  List<Object?> get props => [id, name, url, img];
}
