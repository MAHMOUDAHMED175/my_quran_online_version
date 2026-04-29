import 'package:my_quran/features/radio/domain/entities/radio_entity.dart';
import 'package:my_quran/features/radio/domain/use_cases/get_radios_use_case.dart';
import 'package:my_quran/features/radio/presentation/logic/radio_state.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RadioCubit extends Cubit<RadioState> {
  final GetRadiosUseCase _getRadiosUseCase;
  late AudioPlayer _audioPlayer;

  RadioCubit(this._getRadiosUseCase) : super(const RadioState.initial()) {
    _audioPlayer = AudioPlayer();
  }

  RadioEntity? currentRadio;
  bool isPlaying = false;

  Future<void> fetchRadios() async {
    emit(const RadioState.loading());
    final result = await _getRadiosUseCase();
    result.fold((failure) => emit(RadioState.error(failure.message)), (radios) {
      if (radios.isEmpty) {
        emit(const RadioState.error('soon'));
      } else {
        emit(RadioState.success(radios: radios));
      }
    });
  }

  Future<void> playRadio(RadioEntity radio) async {
    final currentState = state;
    if (currentState is! RadioSuccessState) return;

    if (currentRadio?.id == radio.id && isPlaying) {
      await pauseRadio();
      return;
    }

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(UrlSource(radio.url));
      currentRadio = radio;
      isPlaying = true;

      emit(currentState.copyWith(currentRadio: radio, isPlaying: true));
    } catch (e) {
      // Handle playback error
    }
  }

  Future<void> pauseRadio() async {
    final currentState = state;
    if (currentState is! RadioSuccessState) return;

    await _audioPlayer.pause();
    isPlaying = false;

    emit(currentState.copyWith(isPlaying: false));
  }

  Future<void> stopRadio() async {
    final currentState = state;
    if (currentState is! RadioSuccessState) return;

    await _audioPlayer.stop();
    isPlaying = false;
    currentRadio = null;

    emit(currentState.copyWith(currentRadio: null, isPlaying: false));
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
