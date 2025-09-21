import "package:get/get.dart";
import "package:flutter/material.dart";
import "package:kissanbandhu/utility/utility.dart";
import "package:provider/provider.dart";
import "package:shared_preferences/shared_preferences.dart";

import "HomePage/HomePageProvider.dart";
import "HomePage/HomePageUI.dart";
import "LanguagePage/LanguagepageProvider.dart";
import "LanguagePage/localeString.dart";
import "LeafScanPage/LeafScanPageProvider.dart";

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final pref = await SharedPreferences.getInstance();
  final String currLangCode = pref.getString('LanguageCode') ?? 'en';
  final String currCountryCode = pref.getString('CountryCode') ?? 'US';
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomepageProvider()),
        ChangeNotifierProvider(create: (context) => LanguagePageProvider()),
        ChangeNotifierProvider(create: (context) => LeafScanPageProvider()),
      ],
      child: MyApp(MyCountry: currCountryCode, Mylang: currLangCode),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String MyCountry;
  final String Mylang;
  const MyApp({super.key, required this.MyCountry, required this.Mylang});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      translations: localeString(),
      locale: Locale(Mylang, MyCountry),
      debugShowCheckedModeBanner: false,
      title: 'Kissan Bandhu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: MyAppColors.color2),
      ),
      home: HomePage(),
    );
  }
}
