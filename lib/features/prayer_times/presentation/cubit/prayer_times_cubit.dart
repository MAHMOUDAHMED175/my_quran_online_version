import 'package:geocoding/geocoding.dart';
import 'package:my_quran/features/prayer_times/domain/repository/prayer_times_repository.dart';
import 'package:my_quran/features/prayer_times/presentation/cubit/prayer_times_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class PrayerTimesCubit extends Cubit<PrayerTimesState> {
  final PrayerTimesRepository _repository;

  PrayerTimesCubit(this._repository) : super(const PrayerTimesState.initial());

  Future<void> getPrayerTimes() async {
    emit(const PrayerTimesState.loadingLocation());

    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(const PrayerTimesState.error('Location services are disabled.'));
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(
            const PrayerTimesState.error('Location permissions are denied.'),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        emit(
          const PrayerTimesState.error(
            'Location permissions are permanently denied, we cannot request permissions.',
          ),
        );
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      String? locationName;
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          final placemark = placemarks.first;
          locationName = '${placemark.locality}, ${placemark.country}';
        }
      } catch (e) {
        // ignore
      }

      emit(const PrayerTimesState.loading());

      final date = DateFormat('dd-MM-yyyy').format(DateTime.now());

      final result = await _repository.getPrayerTimes(
        latitude: position.latitude,
        longitude: position.longitude,
        date: date,
      );

      result.fold(
        (failure) => emit(PrayerTimesState.error(failure.message)),
        (prayerData) => emit(
          PrayerTimesState.loaded(prayerData, locationName: locationName),
        ),
      );
    } catch (e) {
      emit(PrayerTimesState.error(e.toString()));
    }
  }
}
