// import 'package:my_quran/core/di/injection_container.dart';
// import 'package:my_quran/core/extensions/context_extension.dart';
// import 'package:my_quran/core/routes/app_routes.dart';
// import 'package:my_quran/core/services/hive/hive_database.dart';
// import 'package:my_quran/core/services/shared_pref/pref_keys.dart';
// import 'package:my_quran/core/services/shared_pref/shared_pref.dart';
// import 'package:flutter/material.dart';

// class AppLogout {
//   factory AppLogout() {
//     return _instance;
//   }

//   AppLogout._();

//   static final AppLogout _instance = AppLogout._();

//   Future<void> logout() async {
//     final context = sl<GlobalKey<NavigatorState>>().currentState!.context;

//     await SharedPref().removePreference(PrefKeys.accessToken);
//     await SharedPref().removePreference(PrefKeys.userId);
//     await SharedPref().removePreference(PrefKeys.userRole);
//     // await HiveDatabase().clearAllBox();

//     if (!context.mounted) return;
//     await context.pushNamedAndRemoveUntil(AppRoutes.login);
//   }
// }
