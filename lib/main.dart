import 'package:my_quran/my_quran.dart';
import 'package:my_quran/core/app/bloc_observer.dart';
import 'package:my_quran/core/app/env.variable.dart';
import 'package:my_quran/core/di/injection_container.dart';
import 'package:my_quran/core/services/shared_pref/shared_pref.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// AIzaSyDipF4U91S5uN74cey95XqEYlRkpbRsDA0
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // BitlyService().initDeepLinks();

  await EnvVariable.instance.init(envType: EnvTypeEnum.dev);

  Bloc.observer = AppBlocObserver();
  await SharedPref().instantiatePreferences();
  await setupInjector();

  // await HiveDatabase().setup();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    MyQuran(), // Wrap your app
  );
}
