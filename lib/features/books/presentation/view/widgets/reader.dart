import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({super.key, required this.pages, required this.bookId});
  final List<String> pages;
  final String bookId;

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  ScrollController? _scrollController;
  int _currentPage = 1;
  double _savedOffset = 0;

  /// مفتاح فريد لكل كتاب/جزء
  String get _prefsKey => "reader_offset_${widget.bookId}";

  @override
  void initState() {
    super.initState();
    _loadSavedOffset();
  }

  @override
  void dispose() {
    _scrollController?.removeListener(_onScroll);
    _scrollController?.dispose();
    super.dispose();
  }

  /// تحميل آخر موضع محفوظ
  Future<void> _loadSavedOffset() async {
    final prefs = await SharedPreferences.getInstance();
    _savedOffset = prefs.getDouble(_prefsKey) ?? 0;

    _scrollController = ScrollController(initialScrollOffset: _savedOffset);
    _scrollController!.addListener(_onScroll);
    setState(() {});

    // تحديث رقم الصفحة بعد ما الـ ListView يترندر
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onScroll();
    });
  }

  /// حفظ موضع السكرول الحالي
  Future<void> _saveOffset() async {
    if (_scrollController == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_prefsKey, _scrollController!.offset);
  }

  /// تحديث رقم الصفحة أثناء السكرول + حفظ الموضع
  void _onScroll() {
    if (_scrollController == null ||
        !_scrollController!.hasClients ||
        _scrollController!.position.maxScrollExtent == 0)
      return;

    final totalPages = widget.pages.length;
    final scrollFraction =
        _scrollController!.offset / _scrollController!.position.maxScrollExtent;
    final newPage = (scrollFraction * totalPages).floor() + 1;
    final clampedPage = newPage.clamp(1, totalPages);

    if (clampedPage != _currentPage) {
      setState(() {
        _currentPage = clampedPage;
      });
    }

    _saveOffset();
  }

  @override
  Widget build(BuildContext context) {
    if (_scrollController == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.book_reader_title)),
      body: SafeArea(
        child: Column(
          children: [
            // النص - سكرول مستمر
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                itemCount: widget.pages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      widget.pages[index],
                      style: TextStyles.black18w700(context),
                    ),
                  );
                },
              ),
            ),

            // رقم الصفحة تحت
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(color: Colors.grey.withValues(alpha: 0.3)),
                ),
              ),
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.page_x_of_y(_currentPage.toString(), widget.pages.length.toString()),
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
