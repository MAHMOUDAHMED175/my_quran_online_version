import 'package:my_quran/features/quran/data/model/quran_audio_model.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';

extension QuranResponseMapper on QuranResponse {
  QuranResponseEntity toEntity({QuranResponse? translationResponse}) {
    return QuranResponseEntity(
      data:
          data?.toEntity(translationData: translationResponse?.data) ??
          const QuranDataEntity(
            surahs: [],
            edition: EditionEntity(
              identifier: '',
              language: '',
              name: '',
              englishName: '',
              format: '',
              type: '',
            ),
          ),
    );
  }
}

extension QuranDataMapper on QuranData {
  QuranDataEntity toEntity({QuranData? translationData}) {
    return QuranDataEntity(
      surahs: List.generate(surahs.length, (index) {
        final surah = surahs[index];
        final transSurah =
            translationData != null && translationData.surahs.length > index
            ? translationData.surahs[index]
            : null;
        return surah.toEntity(translationSurah: transSurah);
      }),
      edition:
          edition?.toEntity() ??
          const EditionEntity(
            identifier: '',
            language: '',
            name: '',
            englishName: '',
            format: '',
            type: '',
          ),
    );
  }
}

extension SurahMapper on Surah {
  SurahEntity toEntity({Surah? translationSurah}) {
    return SurahEntity(
      number: number,
      name: name,
      englishName: englishName,
      englishNameTranslation: englishNameTranslation,
      revelationType: revelationType,
      ayahs: List.generate(ayahs.length, (index) {
        final ayah = ayahs[index];
        final transAyah =
            translationSurah != null && translationSurah.ayahs.length > index
            ? translationSurah.ayahs[index]
            : null;
        return ayah.toEntity(translation: transAyah?.text ?? '');
      }),
    );
  }
}

extension AyahMapper on Ayah {
  AyahEntity toEntity({String translation = ''}) {
    return AyahEntity(
      number: number,
      audio: audio,
      audioSecondary: audioSecondary,
      text: text,
      numberInSurah: numberInSurah,
      juz: juz,
      manzil: manzil,
      page: page,
      ruku: ruku,
      hizbQuarter: hizbQuarter,
      sajda: sajda,
      translation: translation,
    );
  }
}

extension EditionMapper on Edition {
  EditionEntity toEntity() {
    return EditionEntity(
      identifier: identifier,
      language: language,
      name: name,
      englishName: englishName,
      format: format,
      type: type,
    );
  }
}
