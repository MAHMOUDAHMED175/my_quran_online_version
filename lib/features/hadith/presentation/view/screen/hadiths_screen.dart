import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/core/style/fonts/styles.dart';
import 'package:my_quran/features/hadith/presentation/model_view/HadithsCubit.dart';
import 'package:my_quran/features/hadith/presentation/model_view/HadithsState.dart';
import 'package:my_quran/features/hadith/presentation/view/widgets/widgets/hadiths_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HadithsScreen extends StatelessWidget {
  final String title;
  final String id;
  const HadithsScreen({super.key, required this.title, required this.id});

  @override
  Widget build(BuildContext context) {
    context.read<HadithsCubit>().getHadiths(book: id);
    return Directionality(
      textDirection: Localizations.localeOf(context).languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: ColorsManger.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(title, style: TextStyles.white16w700(context)),
          centerTitle: true,
          backgroundColor: const Color(0xFF522700),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: Container(
                width: 40,
                decoration: BoxDecoration(
                  color: ColorsManger.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Localizations.localeOf(context).languageCode == 'ar' ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
                    color: ColorsManger.mainColor,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: BlocBuilder<HadithsCubit, HadithsState>(
          builder: (context, state) {
            if (state is HadithsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HadithsLoaded) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: state.hadiths.length,
                  itemBuilder: (context, index) {
                    return HadithsContainer(
                      hadiths: state.hadiths[index],
                      index: index,
                    );
                  },
                ),
              );
            } else if (state is HadithsError) {
              return Center(child: Icon(Icons.sentiment_dissatisfied));
            } else
              return const Center(child: Icon(Icons.sentiment_dissatisfied));
          },
        ),
      ),
    );
  }
}
