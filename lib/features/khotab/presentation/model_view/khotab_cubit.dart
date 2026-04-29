import 'package:my_quran/features/khotab/domain/entity/khotab_entity.dart';
import 'package:my_quran/features/khotab/domain/use_cases/get_khotab_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'khotab_state.dart';

class KhotabCubit extends Cubit<KhotabState> {
  final GetKhotabUseCase getKhotabUseCase;

  KhotabCubit(this.getKhotabUseCase) : super(InitalKhotabState());

  List<KhotabEntity> khotabs = [];

  Future<void> getKhotab({int page = 1}) async {
    emit(LoadingKhotabState());
    try {
      final fetchedKhotabs = await getKhotabUseCase(page: page);
      khotabs.addAll(fetchedKhotabs);
      emit(LoadedKhotabState(khotabs: khotabs));
    } on Exception catch (e) {
      emit(ErrorKhotabState(message: e.toString()));
    }
  }
}
