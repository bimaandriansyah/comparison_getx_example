import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meet_dentist_app/firebase_options.dart';
import 'package:meet_dentist_app/modules/splash/views/splash_page.dart';
import 'package:meet_dentist_app/routes/routes.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';
import 'package:meet_dentist_app/themes/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PreferenceService.init();
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375.0, 812.0),
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: SplashPage.routeName,
          getPages: AppRoutes.pages,
          theme: AppTheme.lightTheme(),
          themeMode: ThemeMode.light,
          defaultTransition: Transition.fadeIn,
        );
      },
    );
  }
}
