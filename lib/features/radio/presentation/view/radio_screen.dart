import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/features/radio/domain/entities/radio_entity.dart';
import 'package:my_quran/features/radio/presentation/logic/radio_cubit.dart';
import 'package:my_quran/features/radio/presentation/logic/radio_state.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RadioCubit>()..fetchRadios(),
      child: Scaffold(
        backgroundColor: ColorsManger.lightBlack,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            AppLocalizations.of(context)!.quran_radio,
            style: TextStyle(
              color: ColorsManger.white,
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: ColorsManger.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<RadioCubit, RadioState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => Center(
                child: CircularProgressIndicator(color: ColorsManger.mainColor),
              ),
              success: (radios, currentRadio, isPlaying) => Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: radios.length,
                      itemBuilder: (context, index) {
                        final radio = radios[index];
                        final isSelected = currentRadio?.id == radio.id;

                        return FadeInUp(
                          duration: Duration(milliseconds: 300 + (index * 50)),
                          child: Container(
                            margin: EdgeInsets.only(bottom: 12.h),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? ColorsManger.mainColor.withValues(alpha: 0.2)
                                  : ColorsManger.lighterBlack,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: isSelected
                                    ? ColorsManger.mainColor
                                    : Colors.transparent,
                                width: 1,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 8.h,
                              ),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: CachedNetworkImage(
                                  imageUrl: radio.img,
                                  width: 50.w,
                                  height: 50.w,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Container(color: ColorsManger.darkGrey),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.radio),
                                ),
                              ),
                              title: Text(
                                radio.name,
                                style: TextStyle(
                                  color: ColorsManger.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              trailing: IconButton(
                                icon: Icon(
                                  isSelected && isPlaying
                                      ? Icons.pause_circle_filled
                                      : Icons.play_circle_filled,
                                  color: isSelected
                                      ? ColorsManger.mainColor
                                      : ColorsManger.white,
                                  size: 35.sp,
                                ),
                                onPressed: () {
                                  context.read<RadioCubit>().playRadio(radio);
                                },
                              ),
                              onTap: () {
                                context.read<RadioCubit>().playRadio(radio);
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (currentRadio != null)
                    _buildMiniPlayer(context, currentRadio, isPlaying),
                ],
              ),
              error: (message) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: ColorsManger.red,
                      size: 60.sp,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      message == 'soon' ? AppLocalizations.of(context)!.soon_inshaallah : message,
                      style: TextStyle(
                        color: ColorsManger.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (message != 'soon')
                      TextButton(
                        onPressed: () =>
                            context.read<RadioCubit>().fetchRadios(),
                        child: Text(
                          AppLocalizations.of(context)!.try_again,
                          style: TextStyle(color: ColorsManger.mainColor),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMiniPlayer(
    BuildContext context,
    RadioEntity radio,
    bool isPlaying,
  ) {
    return SlideInUp(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        decoration: BoxDecoration(
          color: ColorsManger.lighterBlack,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: CachedNetworkImage(
                imageUrl: radio.img,
                width: 50.w,
                height: 50.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppLocalizations.of(context)!.now_playing,
                    style: TextStyle(
                      color: ColorsManger.mainColor,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    radio.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ColorsManger.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: ColorsManger.white,
                size: 35.sp,
              ),
              onPressed: () {
                if (isPlaying) {
                  context.read<RadioCubit>().pauseRadio();
                } else {
                  context.read<RadioCubit>().playRadio(radio);
                }
              },
            ),
            IconButton(
              icon: Icon(
                Icons.stop_rounded,
                color: ColorsManger.red,
                size: 30.sp,
              ),
              onPressed: () {
                context.read<RadioCubit>().stopRadio();
              },
            ),
          ],
        ),
      ),
    );
  }
}
