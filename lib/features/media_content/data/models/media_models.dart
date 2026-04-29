import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_models.freezed.dart';
part 'media_models.g.dart';

@freezed
class YouTubeChannel with _$YouTubeChannel {
  const factory YouTubeChannel({
    required String id,
    @Default('') String handle,
    required String name,
    @Default('...') String subscribers,
    @Default('...') String videoCount,
    @Default('') String profileImage,
    @Default(
      'https://images.unsplash.com/photo-1585032226651-759b368d7246?q=80&w=1000&auto=format&fit=crop',
    )
    String bannerImage,
    @Default(false) bool isEnglish,
  }) = _YouTubeChannel;

  factory YouTubeChannel.fromJson(Map<String, dynamic> json) =>
      _$YouTubeChannelFromJson(json);

  factory YouTubeChannel.fromMap(
    String id,
    Map<String, String> map, {
    bool isEnglish = false,
  }) {
    return YouTubeChannel(
      id: map['id'] ?? id,
      name: map['name'] ?? '',
      subscribers: map['subscribers'] ?? '...',
      videoCount: map['videoCount'] ?? '...',
      profileImage: map['profileImage'] ?? '',
      isEnglish: isEnglish,
    );
  }
}

@freezed
class YouTubeVideo with _$YouTubeVideo {
  const factory YouTubeVideo({
    required String id,
    required String title,
    required String duration,
    required String thumbnailUrl,
    required String publishedAt,
  }) = _YouTubeVideo;

  factory YouTubeVideo.fromJson(Map<String, dynamic> json) =>
      _$YouTubeVideoFromJson(json);

  factory YouTubeVideo.fromMap(Map<String, dynamic> map) {
    return YouTubeVideo(
      id: map['id'],
      title: map['title'],
      duration: map['duration'],
      thumbnailUrl: map['thumbnailUrl'],
      publishedAt: map['publishedAt'],
    );
  }
}

@freezed
class YouTubePlaylist with _$YouTubePlaylist {
  const factory YouTubePlaylist({
    required String id,
    required String title,
    required String videoCount,
    required String thumbnailUrl,
  }) = _YouTubePlaylist;

  factory YouTubePlaylist.fromJson(Map<String, dynamic> json) =>
      _$YouTubePlaylistFromJson(json);

  factory YouTubePlaylist.fromMap(Map<String, dynamic> map) {
    return YouTubePlaylist(
      id: map['id'],
      title: map['title'],
      videoCount: map['videoCount'],
      thumbnailUrl: map['thumbnailUrl'],
    );
  }
}

final List<YouTubeChannel> islamicChannels = [
  const YouTubeChannel(
    id: 'https://www.youtube.com/@samirmoustafa',
    name: 'الشيخ سمير مصطفى',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AcademyZAD',
    name: 'مجموعة زاد',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@othmanalkamees',
    name: 'عثمان الخميس',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@ftawamostafaaladwy',
    name: 'مصطفى العدوي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@eyadqunaibi',
    name: 'إياد قنيبي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AymanComplete',
    name: 'أيمن عبد الرحيم',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@RabaniaTube',
    name: 'محمد حسين يعقوب',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@alhewenytube',
    name: 'أبو إسحاق الحويني',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@abdelkafytube',
    name: 'عمر عبد الكافي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@DrHazemShouman',
    name: 'حازم شومان',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@mohelghaleez',
    name: 'محمد الغليظ',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AlsaeedanTV',
    name: 'وليد السعيدان',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@elkamali',
    name: 'سعيد الكملي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@islam_sobhi',
    name: 'القارىء إسلام صبحي Islam Sobhi',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@alafasy',
    name: 'مشاري راشد العفاسي',
    profileImage: '...',
  ),

  // --- Arabic Channels ---

  // --- More Arabic Channels ---
  const YouTubeChannel(
    id: 'https://www.youtube.com/@ahmedamer-4373',
    name: 'الشيخ أحمد عامر',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@saoutalsmaa',
    name: 'الشيخ المنشاوي - صوت السماء',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@MUQTATAFAT_ALMASHAYIKH',
    name: 'مقتطفات المشايخ',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@9li9',
    name: 'Abdulrhman Mosad - عبدالرحمن مسعد',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@yasserdosari',
    name: 'الشيخ ياسر الدوسري',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Alqtami',
    name: 'القناة الرسمية للشيخ ناصر القطامي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@MaherAlMuaiqly',
    name: 'الشيخ ماهر المعيقلي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@alquran9855',
    name: 'Al-Qur\'an ',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@MrHezil',
    name: 'نوادر الشيخ سعود الشريم',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AbdulbaasitAbdussamad',
    name: 'الشيخ عبد الباسط عبد الصمد',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@MAYYOUB',
    name: 'الشيخ محمد أيوب',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@عبداللهبصفرالمصحفالمعلم',
    name: 'الشيخ عبد الله بصفر',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@sheikhsudaisofficial',
    name: 'قناة السديس الرسمية',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AlresalahToday',
    name: 'قناة الرسالة',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AlmajdQuranChannelofficial',
    name: 'قناة المجد للقرآن الكريم - Almajd Quran Channel HD',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@SaudiQuranTv',
    name: 'قناة القرآن الكريم',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@SaudiSunnahTv',
    name: 'قناة السنة النبوية',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@AcademyZAD',
    name: 'زاد العلمية',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Waie',
    name: 'بودكاست وعي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@آية-ذ8ك',
    name: 'بودكاست آية',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@Al-Ummah.',
    name: 'قناة أمة واحدة',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Th3message3',
    name: 'ذاكر نايك بالعربي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@islamweb',
    name: 'إسلام ويب',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@dorartv',
    name: 'الدرر السنية',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@NaghmAcademy',
    name: 'تعليم التجويد واحكام القرأن',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@tadabar12',
    name: 'تدبر',
    profileImage: '...',
  ),

  // --- Extra Arabic Channels ---
  const YouTubeChannel(
    id: 'https://www.youtube.com/@altirife',
    name: 'الشيخ عبد العزيز الطريفي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Alrasekhoon',
    name: 'الشيخ صالح المغامسي',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@كتبالخزانة',
    name: '📚 كتب الخزانة 📚',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@aabphilips',
    name: 'د. بلال فيليبس',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@tvIslamQA',
    name: 'الإسلام سؤال وجواب',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@tafsircenter',
    name: 'مركز تفسير',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@Al_almo',
    name: 'قناة العلم',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@EgyptDarAlIfta',
    name: 'دار الإفتاء المصرية',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@OfficialAzharEG',
    name: 'الأزهر الشريف',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@قناةالشيخمحمدبنعليالشنقيطي',
    name: 'قصص إسلامية',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@tvquran22',
    name: 'تلاوات خاشعة',
    profileImage: '...',
  ),

  // --- Arabic Channels (Continue) ---
  const YouTubeChannel(
    id: 'https://www.youtube.com/@sheikhalbadr',
    name: 'الشيخ عبد الرزاق البدر',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@dralfawzann',
    name: 'الشيخ صالح الفوزان',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@user-yf1yb7tc5t',
    name: 'الشيخ عبد العزيز آل الشيخ',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@ALUthaymeen',
    name: 'الشيخ ابن عثيمين',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Alghamidiiofficial',
    name: 'الشيخ عبد الله الغامدي',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@a3rafdink',
    name: 'الشيخ سعد العتيق',
    profileImage: '...',
  ),
  const YouTubeChannel(
    id: 'https://www.youtube.com/@Alrashed1231',
    name: 'الشيخ خالد الراشد',
    profileImage: '...',
  ),

  const YouTubeChannel(
    id: 'https://www.youtube.com/@wahidbaly',
    name: 'الشيخ وحيد بالي',
    profileImage: '...',
  ),

  // --- More English Channels ---
  const YouTubeChannel(
    id: 'https://www.youtube.com/@OneMessageFoundation',
    name: 'One Message Foundation',
    profileImage: '...',
    isEnglish: true,
  ),
];
