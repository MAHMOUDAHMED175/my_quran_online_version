import 'package:my_quran/features/hadith/presentation/view/screen/pdf_view_screen.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:my_quran/features/articles/presentation/logic/articles_cubit.dart';
import 'package:my_quran/features/articles/presentation/logic/articles_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<ArticlesCubit>();
    if (cubit.state is! LoadedArticlesState) {
      cubit.getArticles();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.articles,
          style: GoogleFonts.elMessiri(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF0522700),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: BlocBuilder<ArticlesCubit, ArticlesState>(
        builder: (BuildContext context, state) {
          final cubit = context.read<ArticlesCubit>();
          Widget content;
          if (state is LoadedArticlesState) {
            content = RefreshIndicator(
              onRefresh: () async {
                await cubit.getArticles(page: 1);
              },
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 8,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 16,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.2),
                            spreadRadius: 6,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              state.articles[index].title,
                              style: GoogleFonts.elMessiri(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFA85000),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.articles[index].description,
                              style: GoogleFonts.elMessiri(
                                fontSize: 16,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {
                                if (state
                                    .articles[index]
                                    .pdfUrl
                                    .isNotEmpty) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return PdfViewScreen(
                                          url: state
                                              .articles[index]
                                              .pdfUrl,
                                          title: state
                                              .articles[index]
                                              .title,
                                        );
                                      },
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppLocalizations.of(context)!.no_pdf_content,
                                      ),
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFA85000),
                                elevation: 0,
                                minimumSize: const Size(120, 45),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: Text(
                                AppLocalizations.of(context)!.read_article,
                                style: GoogleFonts.elMessiri(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                itemCount: state.articles.length,
              ),
            );
          } else if (state is ErrorArticlesState) {
            content = Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'حدث خطأ: ${state.message}',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.elMessiri(
                        color: Colors.red, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  IconButton(
                    iconSize: 48,
                    icon: const Icon(Icons.refresh),
                    onPressed: () => cubit.getArticles(
                        page: cubit.currentPage),
                  ),
                ],
              ),
            );
          } else {
            content = const Center(child: CircularProgressIndicator());
          }

          // always show pagination row at bottom, even during error or loading
          return Column(
            children: [
              Expanded(child: content),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      offset: const Offset(0, -2),
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: cubit.currentPage > 1
                          ? () => cubit.previousPage()
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0522700),
                        disabledBackgroundColor: Colors.grey.shade300,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        minimumSize: const Size(90, 40),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.previous,
                        style: GoogleFonts.elMessiri(
                          color: cubit.currentPage > 1
                              ? Colors.white
                              : Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!.page_x_of_y(cubit.currentPage.toString(), cubit.totalPages.toString()),
                      style: GoogleFonts.elMessiri(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0522700),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: cubit.currentPage < cubit.totalPages
                          ? () => cubit.nextPage()
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0522700),
                        disabledBackgroundColor: Colors.grey.shade300,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        minimumSize: const Size(90, 40),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.next,
                        style: GoogleFonts.elMessiri(
                          color: cubit.currentPage < cubit.totalPages
                              ? Colors.white
                              : Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
