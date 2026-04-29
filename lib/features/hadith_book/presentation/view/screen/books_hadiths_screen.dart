import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/hadith_book/presentation/model_view/BooksHadithsCubit.dart';
import 'package:my_quran/features/hadith_book/presentation/model_view/BooksHadithsState.dart';
import 'package:my_quran/features/hadith_book/presentation/view/widgets/person_hadiths_container.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BooksHadithsScreen extends StatefulWidget {
  const BooksHadithsScreen({super.key});

  @override
  State<BooksHadithsScreen> createState() => _BooksHadithsScreenState();
}

class _BooksHadithsScreenState extends State<BooksHadithsScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<BookHadithsCubit>();
    if (cubit.state is! BooksHadithsLoaded) {
      cubit.getBooksHadiths();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManger.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          AppLocalizations.of(context)!.booksHadiths,
          style: TextStyles.white16w700(context),
        ),
        centerTitle: true,
        backgroundColor: ColorsManger.mainColor,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Container(
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_forward_ios, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<BookHadithsCubit, BookHadithsState>(
        builder: (context, state) {
          if (state is BooksHadithsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is BooksHadithsLoaded) {
            print(state.booksHadiths);
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: state.booksHadiths.length,
                itemBuilder: (context, index) {
                  return PersonHadithsContainer(
                    hadiths: state.booksHadiths[index],
                    index: index,
                  );
                },
              ),
            );
          } else if (state is BooksHadithsError) {
            return const Center(child: CupertinoActivityIndicator());
          } else
            return const Center(child: CupertinoActivityIndicator());
        },
      ),
    );
  }
}
