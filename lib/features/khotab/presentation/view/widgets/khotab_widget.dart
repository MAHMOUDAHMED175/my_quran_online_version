import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/features/hadith/presentation/view/screen/pdf_view_screen.dart';
import 'package:my_quran/features/khotab/presentation/model_view/khotab_cubit.dart';
import 'package:my_quran/features/khotab/presentation/model_view/khotab_state.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class KhotabWidget extends StatefulWidget {
  const KhotabWidget({super.key});

  @override
  State<KhotabWidget> createState() => _KhotabWidgetState();
}

class _KhotabWidgetState extends State<KhotabWidget> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<KhotabCubit>();
    if (cubit.state is! LoadedKhotabState) {
      cubit.getKhotab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<KhotabCubit, KhotabState>(
      builder: (BuildContext context, state) {
        if (state is LoadedKhotabState) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
            child: ListView.builder(
              itemCount: state.khotabs.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 16,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorsManger.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: ColorsManger.grey.withOpacity(0.2),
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
                            state.khotabs[index].name,
                            style: GoogleFonts.elMessiri(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFA85000),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.khotabs[index].description,
                            style: GoogleFonts.elMessiri(
                              fontSize: 16,
                              color: ColorsManger.grey.withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return PdfViewScreen(
                                      url: state.khotabs[index].pdfUrl,
                                      title: state.khotabs[index].name,
                                    );
                                  },
                                ),
                              );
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
                              AppLocalizations.of(context)!.read_khotba,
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
            ),
          );
        } else if (state is ErrorKhotabState) {
          return Center(child: Text(' Error is ${state.message}'));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}

// class PdfViewScreen extends StatelessWidget {
//   final String url;
//   const PdfViewScreen({super.key, required this.url});

//   @override
//   Widget build(BuildContext context) {
//     print("Download URL: $url");
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           centerTitle: true,
//           title: const Text(
//             'عرض الخطبة',
//             style: TextStyle(color: Colors.white),
//           ),
//           backgroundColor: const Color(0xFF0522700),
//           actions: [
//             IconButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               icon: Icon(Icons.arrow_forward_ios, color: Colors.white),
//             ),
//           ],
//         ),
//         body: const PDF().cachedFromUrl(
//           url,
//           placeholder: (progress) => Center(child: Text(' $progress%')),
//           errorWidget: (error) =>
//               Center(child: Text(' error during doumnload is ${error} ')),
//         ),
//       ),
//     );
//   }
// }
