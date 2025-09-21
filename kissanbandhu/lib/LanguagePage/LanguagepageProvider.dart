import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';

class LanguagePageProvider extends ChangeNotifier {
  final List<Map<String, String>> languages = [
    {
      "name": "English",
      "native": "English",
      "symbol": "Aa",
      "langCode": 'en',
      "langCountry": 'US',
    },
    {
      "name": "Hindi",
      "native": "हिंदी",
      "symbol": "आ",
      "langCode": 'hi',
      "langCountry": 'IN',
    },
    {
      "name": "Punjabi",
      "native": "ਪੰਜਾਬੀ",
      "symbol": "ਪ",
      "langCode": 'pa',
      "langCountry": 'IN',
    },
  ];

  String currLangCode = '';
  String currCountryCode = '';
  Future<void> checkCurrLang() async {
    final pref = await SharedPreferences.getInstance();
    currLangCode = pref.getString('LanguageCode') ?? 'en';
    currCountryCode = pref.getString('CountryCode') ?? 'US';
    print("language check fn called");
    notifyListeners();
  }

  Future<void> changeLanguage(String LangCode, String Country) async {
    Get.updateLocale(Locale(LangCode, Country));
    final pref = await SharedPreferences.getInstance();
    await pref.setString('LanguageCode', LangCode);
    await pref.setString('CountryCode', Country);
    currLangCode = LangCode;
    currCountryCode = Country;
    notifyListeners();
  }
}
