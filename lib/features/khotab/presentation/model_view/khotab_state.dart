import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';

abstract class KhotabState {}

class InitalKhotabState extends KhotabState {}

class LoadedKhotabState extends KhotabState {
  final List<KhotabEntity> khotabs;
  LoadedKhotabState({required this.khotabs});
}

class ErrorKhotabState extends KhotabState {
  final String message;
  ErrorKhotabState({required this.message});
}

class LoadingKhotabState extends KhotabState {}
