import 'dart:math';

import 'package:my_quran/core/style/colors/colors_manager.dart';
import 'package:my_quran/features/qibla/presentation/widgets/blue_arrow_painter.dart';
import 'package:my_quran/features/qibla/presentation/widgets/compass.dart';
import 'package:my_quran/l10n/app_localizations.dart';
import 'package:adhan_dart/adhan_dart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';

class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen> {
  Future<Position>? getPosition;

  @override
  void initState() {
    super.initState();
    getPosition = _determinePosition();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.qibla,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: ColorsManger.mainColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<Position>(
          future: getPosition,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              Position positionResult = snapshot.data!;
              Coordinates coordinates = Coordinates(
                positionResult.latitude,
                positionResult.longitude,
              );
              double qiblaDirection = Qibla.qibla(coordinates);
              return StreamBuilder(
                stream: FlutterCompass.events,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text(AppLocalizations.of(context)!.error_reading_heading(snapshot.error.toString())),
                    );
                  }

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorsManger.mainColor,
                      ),
                    );
                  }

                  double? direction = snapshot.data!.heading;

                  if (direction == null) {
                    return Center(
                      child: Text(AppLocalizations.of(context)!.device_no_sensors),
                    );
                  }

                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          ColorsManger.mainColor.withValues(alpha: 0.05),
                          ColorsManger.mainColor.withValues(alpha: 0.15),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 20.h),
                        Text(
                          AppLocalizations.of(context)!.qibla_direction,
                          style: TextStyle(
                            color: ColorsManger.mainColor,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          showHeading(context, direction, qiblaDirection),
                          style: TextStyle(
                            color: ColorsManger.darkGrey,
                            fontSize: 18.sp,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        Expanded(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Decorative Background Circle
                              Container(
                                width: 300.w,
                                height: 300.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                              ),

                              Transform.rotate(
                                angle: -2 * pi * (direction / 360),
                                child: CustomPaint(
                                  size: size,
                                  painter: CompassCustomPainter(
                                    angle: direction,
                                  ),
                                ),
                              ),

                              // Main Qibla Arrow (Blue)
                              // Rotated exactly as the icon was:
                              // Parent rotate: -heading
                              // Child rotate: +qiblaDirection
                              // Result = Qibla - Heading (Relative to North)
                              Transform.rotate(
                                angle: -2 * pi * (direction / 360),
                                child: Transform(
                                  alignment: FractionalOffset.center,
                                  transform: Matrix4.rotationZ(
                                    qiblaDirection * pi / 180,
                                  ),
                                  origin: Offset.zero,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      CustomPaint(
                                        size: Size(
                                          120.w,
                                          120.w,
                                        ), // Adjust size for arrow
                                        painter: BlueArrowPainter(),
                                      ),
                                      Container(
                                        padding: EdgeInsets.all(8.w),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.mosque,
                                          size: 25.h,
                                          color: ColorsManger.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 40.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24.w,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: ColorsManger.mainColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            "${AppLocalizations.of(context)!.makkah}: ${qiblaDirection.toStringAsFixed(1)}°",
                            style: TextStyle(
                              color: ColorsManger.mainColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(
              child: CircularProgressIndicator(color: ColorsManger.mainColor),
            );
          },
        ),
      ),
    );
  }
}

Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.',
    );
  }

  return await Geolocator.getCurrentPosition();
}

String showHeading(BuildContext context, double direction, double qiblaDirection) {
  return qiblaDirection.toInt() != direction.toInt()
      ? '${direction.toStringAsFixed(0)}°'
      : AppLocalizations.of(context)!.facing_makkah;
}
