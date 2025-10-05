import 'package:flutter/material.dart';
import 'package:fruit_salad_app/basketlist.dart';
import 'package:fruit_salad_app/homepage.dart';
import 'package:fruit_salad_app/splashScreen.dart';
import 'package:device_preview_plus/device_preview_plus.dart';

void main() => runApp(
  DevicePreview(
    enabled: true,
    builder: (context) => MainApp(), // Wrap your app
  ),
);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
            brightness: Brightness.light,
            fontFamily: "Brandon",
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            fontFamily: "Brandon",
          ),


      debugShowCheckedModeBanner: false,
      color: Colors.white,

      home: Homepage(),

    );
  }
}
