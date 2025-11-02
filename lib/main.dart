import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:fruit_salad_app/track_order.dart';
import 'package:provider/provider.dart';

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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ProductProvider(),
          )
      ],
      child: MaterialApp(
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
      
        home: TrackOrderPage(),
      
      ),
    );
  }
}
