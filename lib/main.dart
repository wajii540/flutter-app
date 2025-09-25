import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pract/navigation/app_routing.dart';
import 'package:flutter_pract/provider/counter_provider.dart';
import 'package:flutter_pract/utils/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // its ensure that firebase is intialize or app run hone se phly firebase intialize hojye
  await Firebase.initializeApp(
    //ye wali line firebase intialize kr rhi hai
    options: const FirebaseOptions(
      apiKey: //client [0]["api key"] [0] ["current key"]
          "AIzaSyAvTh2mFspTTy2XsYXNaQIPnYLQeqvEGaU",
      appId: //client [0]["client_info"] ["mobile_sdk_app id"]
          "1:354403965936:android:939d8cb84c8423b92b9b35",
      messagingSenderId: "354403965936", //project info["project number"]
      projectId: "flutter-practices-76024", //project info["project id"]
    ),
  );
  runApp(const MyApp());
}

/// The route configuration.

/// The main app.
class MyApp extends StatelessWidget {
  /// Constructs a [MyApp]
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => CounterProvider())],
      child: MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,

        // /? Second way
      ),
    );
  }
}
