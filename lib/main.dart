import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/tabs/home_view.dart';
import 'package:islami_app/tabs/onboarding.dart';
import 'package:islami_app/tabs/quran_tab/quran_model.dart';
import 'tabs/quran_tab/quran_view_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      designSize: const Size(430, 932),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (context) => const MyHomePage(), // Onboarding
            '/home': (context) => const HomeView(),
          },
          onGenerateRoute: (settings) {
            if (settings.name == QranViewDetails.routeName) {
              final model = settings.arguments as SuraDetailsModel;
              return MaterialPageRoute(
                builder: (_) => QranViewDetails(model: model),
              );
            }
            return MaterialPageRoute(builder: (_) => const MyHomePage());
          },
        );
      },
    );
  }
}
