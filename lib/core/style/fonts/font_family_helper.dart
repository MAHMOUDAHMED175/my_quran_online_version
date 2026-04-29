import 'package:my_quran/core/services/shared_pref/pref_keys.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';

class FontFamilyHelper {
  const FontFamilyHelper._();

  static bool isArabic() {
    final currentLanguage = SharedPref().getBoolean(PrefKeys.language);
    if (currentLanguage == true) {
      return true;
    } else {
      return false;
    }
  }
}
