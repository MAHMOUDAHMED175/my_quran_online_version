import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/features/media_content/data/models/media_models.dart';
import 'package:my_quran/features/media_content/presentation/logic/media_cubit.dart';
import 'package:my_quran/features/media_content/presentation/view/media_content_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MediaContentScreen extends StatelessWidget {
  const MediaContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<MediaCubit>()..fetchChannelData(islamicChannels.first),
      child: const MediaContentView(),
    );
  }
}
