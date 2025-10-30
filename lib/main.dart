import 'package:city_guide/screens/home_page.dart';
import 'package:city_guide/screens/login_page.dart';
import 'package:city_guide/screens/splash_screen.dart';
import 'package:city_guide/services/auth_service.dart';
import 'package:city_guide/services/firestore_service.dart';
import 'package:city_guide/themes/styles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';

import 'firebase_options.dart';
import 'firebase_options_manual.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  // initialize firebase (web requires options)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    DevicePreview(
      enabled: true, // set to false to disable
      builder: (context) => MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Provide auth and firestore services app-wide
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<FirestoreService>(create: (_) => FirestoreService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        title: 'City Guide',
        theme: AppStyles.lightTheme,
        home: SplashScreen(),
        routes: {
          '/login': (context) => LoginPage(),
          '/home': (context) => HomePage(),
        },
      ),
    );
  }
}