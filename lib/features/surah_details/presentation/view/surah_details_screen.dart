import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/tafsir/domain/entities/tafsir_entities.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/features/quran/domain/entities/quran_entities.dart';
import 'package:my_quran/features/quran/data/service/quran_bookmark_service.dart';
import 'package:my_quran/core/app/app_cubit/cubit/app_cubit_cubit.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_cubit.dart';
import 'package:my_quran/features/quran/presentation/cubit/quran_state.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/features/tafsir/presentation/logic/tafsir_cubit.dart';
import 'package:my_quran/features/tafsir/presentation/logic/tafsir_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:share_plus/share_plus.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class SurahDetailsScreen extends StatefulWidget {
  final SurahEntity surah;
  final int? initialAyahIndex;
  const SurahDetailsScreen({
    super.key,
    required this.surah,
    this.initialAyahIndex,
  });

  @override
  State<SurahDetailsScreen> createState() => _SurahDetailsScreenState();
}

enum AutoScrollSpeed {
  slow(15, 3000),
  medium(10, 2000),
  fast(3, 1000);

  final double step;
  final int durationMs;

  const AutoScrollSpeed(this.step, this.durationMs);

  String getLabel(BuildContext context) {
    switch (this) {
      case AutoScrollSpeed.slow:
        return AppLocalizations.of(context)!.autoscroll_slow;
      case AutoScrollSpeed.medium:
        return AppLocalizations.of(context)!.autoscroll_medium;
      case AutoScrollSpeed.fast:
        return AppLocalizations.of(context)!.autoscroll_fast;
    }
  }
}

class _SurahDetailsScreenState extends State<SurahDetailsScreen> {
  bool _isAutoScrolling = false;
  AutoScrollSpeed _selectedSpeed = AutoScrollSpeed.medium;
  bool _isMushafMode = false;
  final ItemScrollController _itemScrollController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  final AudioPlayer _audioPlayer = AudioPlayer();
  int? _playingAyahIndex;
  final Set<int> _showTranslationAyahs = {};
  final Set<int> _showTafsirAyahs = {};
  final ValueNotifier<Set<int>> _bookmarkedAyahs = ValueNotifier<Set<int>>({});
  bool _isBookmarking = false;
  late final TafsirCubit _tafsirCubit;
  late final QuranCubit _quranCubit;

  @override
  void initState() {
    super.initState();
    _tafsirCubit = sl<TafsirCubit>()..fetchTafsir(widget.surah.number);
    _quranCubit = sl<QuranCubit>()..fetchTajweedData(widget.surah.number);

    _audioPlayer.onPlayerComplete.listen((event) {
      if (mounted) {
        _playNextAyah();
      }
    });

    if (widget.initialAyahIndex != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToAyah(widget.initialAyahIndex!);
      });
    }
    _loadBookmarks();
  }

  void _loadBookmarks() async {
    final lastRead = await QuranBookmarkService.getLastRead();
    _bookmarkedAyahs.value = {
      if (lastRead != null && lastRead['surahIndex'] == widget.surah.number - 1)
        lastRead['ayahIndex'] + 1, // since ayahIndex is 0-based
    };
  }

  void _scrollToAyah(int index) {
    if (_itemScrollController.isAttached) {
      _itemScrollController.scrollTo(
        index: index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0.2,
      );
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    // _itemScrollController.dispose();
    super.dispose();
  }

  void _toggleAudio(AyahEntity ayah, int index) async {
    if (_playingAyahIndex == index) {
      await _audioPlayer.pause();
      setState(() {
        _playingAyahIndex = null;
      });
    } else {
      String audioUrl = ayah.audio.isNotEmpty
          ? ayah.audio
          : (ayah.audioSecondary.isNotEmpty ? ayah.audioSecondary.first : '');
      if (audioUrl.isNotEmpty) {
        await _audioPlayer.play(UrlSource(audioUrl));
        setState(() {
          _playingAyahIndex = index;
        });
        // Scroll to the playing ayah
        _scrollToAyah(index - 1);
      }
    }
  }

  void _playNextAyah() {
    if (_playingAyahIndex != null &&
        _playingAyahIndex! < widget.surah.ayahs.length) {
      int nextIndex = _playingAyahIndex! + 1;
      _toggleAudio(widget.surah.ayahs[nextIndex - 1], nextIndex);
    } else {
      setState(() {
        _playingAyahIndex = null;
      });
    }
  }

  Future<void> _toggleBookmark(AyahEntity ayah, int index) async {
    if (_isBookmarking) return;
    _isBookmarking = true;
    try {
      final isBookmarked = await QuranBookmarkService.isBookmarked(
        widget.surah.number - 1,
        index - 1,
      );
      if (isBookmarked) {
        await QuranBookmarkService.removeBookmark();
        _bookmarkedAyahs.value = {};
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Bookmark removed'),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      } else {
        await QuranBookmarkService.saveBookmark(
          surahIndex: widget.surah.number - 1,
          ayahIndex: index - 1,
          surahName: widget.surah.name,
          ayahNumber: index,
        );
        _bookmarkedAyahs.value = {index};
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.bookmark_saved),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      }
    } finally {
      _isBookmarking = false;
    }
  }

  String _arabicNumber(int number) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    String res = number.toString();
    for (int i = 0; i < english.length; i++) {
      res = res.replaceAll(english[i], arabic[i]);
    }
    return res;
  }

  void _toggleAutoScroll() {
    if (_isAutoScrolling) {
      setState(() {
        _isAutoScrolling = false;
      });
    } else {
      _showAutoScrollSpeedDialog();
    }
  }

  void _showAutoScrollSpeedDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            AppLocalizations.of(context)!.choose_scroll_speed,
            textAlign: TextAlign.center,
            style: TextStyles.black18w300(context).copyWith(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              color: ColorsManger.mainColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: AutoScrollSpeed.values.map((speed) {
              return ListTile(
                title: Text(
                  speed.getLabel(context),
                  textAlign: TextAlign.center,
                  style: TextStyles.black16w700(context),
                ),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    _selectedSpeed = speed;
                    _isAutoScrolling = true;
                  });
                  _startAutoScroll();
                },
              );
            }).toList(),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
        );
      },
    );
  }

  void _startAutoScroll() async {
    // ScrollablePositionedList doesn't support pixel-based smooth auto-scroll as easily.
    // For now, disabling this or using index-based scrolling.
    int currentIndex = 0;
    while (_isAutoScrolling) {
      if (_itemScrollController.isAttached) {
        currentIndex++;
        if (currentIndex >= widget.surah.ayahs.length) {
          setState(() {
            _isAutoScrolling = false;
          });
          break;
        }
        _itemScrollController.scrollTo(
          index: currentIndex,
          duration: Duration(milliseconds: _selectedSpeed.durationMs * 5),
          curve: Curves.linear,
        );
      }
      await Future.delayed(
        Duration(milliseconds: _selectedSpeed.durationMs * 5),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _tafsirCubit),
        BlocProvider.value(value: _quranCubit),
      ],
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.grey[350],
            appBar: AppBar(
              backgroundColor: ColorsManger.mainColor,
              title: Text(
                widget.surah.name,
                style: TextStyles.white20w700(context),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    _isAutoScrolling
                        ? Icons.pause
                        : Icons.keyboard_double_arrow_down,
                    color: Colors.white,
                  ),
                  onPressed: _toggleAutoScroll,
                ),
                IconButton(
                  icon: Icon(Icons.settings_rounded, color: Colors.white),
                  onPressed: () => _showSettingsBottomSheet(context),
                ),
              ],
            ),

            body: _isMushafMode
                ? _buildMushafView(context)
                : ScrollablePositionedList.separated(
                    itemScrollController: _itemScrollController,
                    itemPositionsListener: _itemPositionsListener,
                    itemCount: widget.surah.ayahs.length,
                    itemBuilder: (context, index) {
                      return _buildAyahCard(
                        context,
                        widget.surah.ayahs[index],
                        index + 1,
                        ValueKey(index),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Container(height: 10.h, color: Colors.grey[500]);
                    },
                  ),
          );
        },
      ),
    );
  }

  Widget _buildMushafView(BuildContext context) {
    return ScrollablePositionedList.builder(
      itemScrollController: _itemScrollController,
      itemPositionsListener: _itemPositionsListener,
      padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 20.w),
      itemCount: widget.surah.ayahs.length,
      itemBuilder: (context, idx) {
        final ayah = widget.surah.ayahs[idx];
        return BlocBuilder<QuranCubit, QuranState>(
          builder: (context, quranState) {
            String tajweedText = ayah.text;

            quranState.maybeWhen(
              tajweedLoaded: (tajweedData) {
                final tajweedMap = {for (var v in tajweedData.verses) v.id: v};
                final tajweedVerse = tajweedMap[ayah.number];
                final rawTajweedText =
                    tajweedVerse?.textUthmaniTajweed ?? ayah.text;

                tajweedText = rawTajweedText
                    .replaceAll('<tajweed', '<span')
                    .replaceAll('</tajweed>', '</span>')
                    .replaceAllMapped(
                      RegExp(r'class=([a-zA-Z0-9_-]+)(?=[ >])'),
                      (match) => 'class="${match.group(1)}"',
                    );

                tajweedText = tajweedText.replaceAll(
                  RegExp(r'<span class="?end"?>.*?</span>'),
                  '',
                );

                tajweedText = tajweedText.replaceAllMapped(
                  RegExp(r'(?<!<span[^>]*>)\u0670(?![^<]*</span>)'),
                  (match) =>
                      '<span class="madda_normal">${match.group(0)}</span>',
                );

                tajweedText = tajweedText.replaceAllMapped(
                  RegExp(r'(?<!<span[^>]*>)\u06ED(?![^<]*</span>)'),
                  (match) => '<span class="iqlab">${match.group(0)}</span>',
                );

                if (ayah.sajda) {
                  tajweedText = '<span class="sajda">$tajweedText</span>';
                }
              },
              orElse: () {},
            );

            return Container(
              key: ValueKey(idx),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
              decoration: BoxDecoration(
                color: _playingAyahIndex == idx + 1
                    ? ColorsManger.mainColor.withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: BlocBuilder<AppCubit, AppCubitState>(
                builder: (context, state) {
                  final cubit = context.watch<AppCubit>();
                  final currentFont = cubit.currentFontFamily;
                  final fontSize = cubit.fontSize;
                  return GestureDetector(
                    onLongPress: () =>
                        _showAyahActionsBottomSheet(context, ayah, idx + 1),
                    onTap: () => _toggleAudio(ayah, idx + 1),
                    child: Html(
                      key: ValueKey('${currentFont}_$fontSize'),
                      data:
                          '${tajweedText} ﴿${_arabicNumber(ayah.numberInSurah)}﴾',
                      style: {
                        "body": Style(
                          fontFamily: currentFont,
                          fontSize: FontSize(fontSize.sp),
                          color: Colors.black,
                          textAlign: TextAlign.justify,
                          direction: TextDirection.rtl,
                          lineHeight: const LineHeight(1.8),
                        ),
                        ".ham_wasl": Style(color: Colors.grey),
                        ".laam_shamsiyah": Style(color: Colors.grey),
                        ".madda_normal": Style(color: Colors.red),
                        ".madda_permissible": Style(
                          color: const Color(0xFFE91E63),
                        ),
                        ".madda_obligatory": Style(color: Colors.red),
                        ".madda_necessary": Style(
                          color: const Color(0xFF880E4F),
                        ),
                        ".ghunnah": Style(color: Colors.green),
                        ".idgham_ghunnah": Style(color: Colors.green),
                        ".idgham_mutajanisayn": Style(color: Colors.green),
                        ".idgham_mutaqaribayn": Style(color: Colors.green),
                        ".idgham_shafawi": Style(color: Colors.green),
                        ".idgham_wo_ghunnah": Style(color: Colors.grey),
                        ".ikhafa": Style(color: Colors.blue),
                        ".ikhafa_shafawi": Style(color: Colors.blue),
                        ".qalaqah": Style(color: Colors.orange[900]),
                        ".iqlab": Style(color: Colors.pink),
                        ".sajda": Style(
                          textDecoration: TextDecoration.overline,
                          textDecorationColor: Colors.black,
                          padding: HtmlPaddings.only(top: 10),
                        ),
                      },
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAyahCard(
    BuildContext context,
    AyahEntity ayah,
    int index,
    Key key,
  ) {
    Color? bgColor = index % 2 != 0
        ? Colors.grey[300] // رمادي أغمق من 200
        : const Color(0xFFFFCC80);
    return Directionality(
      key: key,
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(0.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Text(
                    '$index',
                    style: TextStyles.black14w500(
                      context,
                    ).copyWith(color: Colors.black),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.translate_rounded,
                        size: 20.sp,
                        color: _showTranslationAyahs.contains(ayah.number)
                            ? ColorsManger.mainColor
                            : null,
                      ),
                      onPressed: () {
                        setState(() {
                          if (_showTranslationAyahs.contains(ayah.number)) {
                            _showTranslationAyahs.remove(ayah.number);
                          } else {
                            _showTranslationAyahs.add(ayah.number);
                          }
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.info_outline_rounded,
                        size: 20.sp,
                        color: _showTafsirAyahs.contains(index)
                            ? ColorsManger.mainColor
                            : null,
                      ),
                      onPressed: () {
                        setState(() {
                          if (_showTafsirAyahs.contains(index)) {
                            _showTafsirAyahs.remove(index);
                          } else {
                            _showTafsirAyahs.add(index);
                          }
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.share_rounded, size: 20.sp),
                      onPressed: () {
                        Share.share("${ayah.text}\n${ayah.numberInSurah}");
                      },
                    ),
                    IconButton(
                      icon: Icon(
                        _playingAyahIndex == index
                            ? Icons.pause_circle_outline_rounded
                            : Icons.play_circle_outline_rounded,
                        size: 20.sp,
                        color: _playingAyahIndex == index
                            ? ColorsManger.mainColor
                            : null,
                      ),
                      onPressed: () {
                        print(_playingAyahIndex);
                        print(index);
                        return _toggleAudio(ayah, index);
                      },
                    ),
                    ValueListenableBuilder<Set<int>>(
                      valueListenable: _bookmarkedAyahs,
                      builder: (context, bookmarkedSet, child) {
                        return IconButton(
                          icon: Icon(
                            bookmarkedSet.contains(index)
                                ? Icons.bookmark
                                : Icons.bookmark_border_rounded,
                            size: 20.sp,
                            color: bookmarkedSet.contains(index)
                                ? Colors.black
                                : null,
                          ),
                          onPressed: () => _toggleBookmark(ayah, index),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10.h),
            if (ayah.sajda) ...[
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.black, width: 1.5),
                  ),
                ),
              ),
              SizedBox(height: 0.h),
            ],
            Text(
              '﴿${ayah.text}﴾' +
                  (ayah.sajda ? AppLocalizations.of(context)!.sajda_label : ""),

              style: TextStyles.black24w700(context).copyWith(
                fontFamily: 'Amiri',
                fontSize: context.watch<AppCubit>().fontSize.sp,
                color: Colors.black,
              ),
            ),
            if (_showTranslationAyahs.contains(ayah.number)) ...[
              SizedBox(height: 12.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: ColorsManger.mainColor.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.english_translation,
                          style: TextStyles.black12w500(context).copyWith(
                            color: ColorsManger.mainColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.copy_rounded,
                            size: 16.sp,
                            color: ColorsManger.mainColor,
                          ),
                          onPressed: () {
                            Share.share(
                              "Ayah ${ayah.numberInSurah}:\n${ayah.translation}",
                            );
                          },
                        ),
                      ],
                    ),
                    Text(
                      ayah.translation.isNotEmpty
                          ? ayah.translation
                          : AppLocalizations.of(
                              context,
                            )!.translation_not_available,
                      style: TextStyles.black14w500(
                        context,
                      ).copyWith(fontFamily: 'Roboto', height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
            if (_showTafsirAyahs.contains(index)) ...[
              SizedBox(height: 12.h),
              BlocBuilder<TafsirCubit, TafsirState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox.shrink(),
                    loading: () => const Center(
                      child: CircularProgressIndicator(
                        color: ColorsManger.mainColor,
                      ),
                    ),
                    success: (tafsir) {
                      TafsirAyahEntity? ayahTafsir;
                      try {
                        ayahTafsir = tafsir.ayahs.firstWhere(
                          (ayah) => ayah.ayah == index,
                        );
                      } catch (e) {
                        ayahTafsir = null;
                      }
                      final tafsirText =
                          ayahTafsir?.text ??
                          AppLocalizations.of(context)!.tafsir_not_available;
                      return Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: ColorsManger.mainColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: ColorsManger.mainColor.withOpacity(0.3),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.tafsir_moyassar,
                              style: TextStyles.black12w500(context).copyWith(
                                color: ColorsManger.mainColor,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              tafsirText,
                              style: TextStyles.black14w500(context).copyWith(
                                fontFamily: 'Amiri',
                                height: 1.6,
                                fontSize:
                                    (context.read<AppCubit>().fontSize - 6).sp,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    error: (message) => Center(
                      child: Text(
                        '${AppLocalizations.of(context)!.tafsir_error}: $message',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showSettingsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: EdgeInsets.all(20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50.w,
                      height: 5.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    AppLocalizations.of(context)!.reading_settings,
                    style: TextStyles.black18w300(
                      context,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.menu_book_rounded,
                            color: ColorsManger.mainColor,
                            size: 24.sp,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            AppLocalizations.of(context)!.view_as_mushaf,
                            style: TextStyles.black16w700(context),
                          ),
                        ],
                      ),
                      Switch(
                        value: _isMushafMode,
                        activeColor: ColorsManger.mainColor,
                        onChanged: (val) {
                          setModalState(() => _isMushafMode = val);
                          setState(() => _isMushafMode = val);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    AppLocalizations.of(context)!.font_size,
                    style: TextStyles.black14w500(context),
                  ),
                  Slider(
                    value: context.watch<AppCubit>().fontSize,
                    min: 16,
                    max: 48,
                    activeColor: ColorsManger.mainColor,
                    onChanged: (val) {
                      context.read<AppCubit>().changeFontSize(val);
                      setModalState(() {});
                    },
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAyahActionsBottomSheet(
    BuildContext context,
    AyahEntity ayah,
    int index,
  ) {
    final tafsirCubit = BlocProvider.of<TafsirCubit>(context);
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      builder: (bottomSheetContext) {
        return BlocProvider.value(
          value: tafsirCubit,
          child: Container(
            padding: EdgeInsets.all(24.w),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.share_rounded,
                              color: ColorsManger.mainColor,
                            ),
                            onPressed: () {
                              Share.share(
                                "${ayah.text}\n${ayah.numberInSurah}",
                              );
                              Navigator.pop(context);
                            },
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.bookmark_border_rounded,
                              color: ColorsManger.mainColor,
                            ),
                            onPressed: () {
                              _toggleBookmark(ayah, index);
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                      Text(
                        '${AppLocalizations.of(context)!.ayah_label} $index',
                        style: TextStyles.black18w300(context).copyWith(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                          color: ColorsManger.mainColor,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  SizedBox(height: 10.h),
                  Text(
                    AppLocalizations.of(context)!.tafsir_moyassar,
                    style: TextStyles.black16w700(context).copyWith(
                      color: ColorsManger.mainColor,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 12.h),
                  BlocBuilder<TafsirCubit, TafsirState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => const SizedBox.shrink(),
                        loading: () => const Center(
                          child: CircularProgressIndicator(
                            color: ColorsManger.mainColor,
                          ),
                        ),
                        success: (tafsir) {
                          TafsirAyahEntity? ayahTafsir;
                          try {
                            ayahTafsir = tafsir.ayahs.firstWhere(
                              (ayah) => ayah.ayah == index,
                            );
                          } catch (e) {
                            ayahTafsir = null;
                          }
                          final tafsirText =
                              ayahTafsir?.text ??
                              AppLocalizations.of(
                                context,
                              )!.tafsir_not_available;
                          return Column(
                            children: [
                              Text(
                                tafsirText,
                                textAlign: TextAlign.right,
                                style: TextStyles.black16w700(context).copyWith(
                                  fontFamily: 'Amiri',
                                  height: 1.6,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ],
                          );
                        },
                        error: (message) => Text(
                          '${AppLocalizations.of(context)!.tafsir_error}: $message',
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 24.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManger.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.done,
                        style: TextStyles.white16w300(
                          context,
                        ).copyWith(fontFamily: 'Cairo', fontSize: 14.sp),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
