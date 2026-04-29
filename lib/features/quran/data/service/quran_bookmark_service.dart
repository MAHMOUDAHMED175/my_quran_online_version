import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class QuranBookmarkService {
  static const String _lastReadSurahIndexKey = 'last_read_surah_index';
  static const String _lastReadAyahIndexKey = 'last_read_ayah_index';
  static const String _lastReadSurahNameKey = 'last_read_surah_name';
  static const String _lastReadAyahNumberKey = 'last_read_ayah_number';

  static Future<void> saveBookmark({
    required int surahIndex,
    required int ayahIndex,
    required String surahName,
    required int ayahNumber,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastReadSurahIndexKey, surahIndex);
    await prefs.setInt(_lastReadAyahIndexKey, ayahIndex);
    await prefs.setString(_lastReadSurahNameKey, surahName);
    await prefs.setInt(_lastReadAyahNumberKey, ayahNumber);
  }

  static Future<void> removeBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_lastReadSurahIndexKey);
    await prefs.remove(_lastReadAyahIndexKey);
    await prefs.remove(_lastReadSurahNameKey);
    await prefs.remove(_lastReadAyahNumberKey);
  }

  static Future<Map<String, dynamic>?> getLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_lastReadSurahIndexKey)) return null;

    return {
      'surahIndex': prefs.getInt(_lastReadSurahIndexKey),
      'ayahIndex': prefs.getInt(_lastReadAyahIndexKey),
      'surahName': prefs.getString(_lastReadSurahNameKey),
      'ayahNumber': prefs.getInt(_lastReadAyahNumberKey),
    };
  }

  static Future<bool> isBookmarked(int surahIndex, int ayahIndex) async {
    final lastRead = await getLastRead();
    if (lastRead == null) return false;
    return lastRead['surahIndex'] == surahIndex &&
        lastRead['ayahIndex'] == ayahIndex;
  }
}
