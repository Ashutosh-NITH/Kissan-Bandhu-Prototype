import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../utility/utility.dart';
import 'LanguagepageProvider.dart';

class LanguagePage extends StatefulWidget {
  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<LanguagePageProvider>().checkCurrLang();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.color2,

      body: Consumer<LanguagePageProvider>(
        builder: (ctx, provider, __) {
          return Column(
            children: [
              Container(
                color: MyAppColors.color3,
                height: MediaQuery.of(context).size.height * 0.050,
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.01),
              Text(
                "Please Select Your Language.".tr,
                style: AppTextStyles.heading6,
                textAlign: TextAlign.center,
              ),

              Expanded(
                child: GridView.builder(
                  itemCount: provider.languages.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.6,
                  ),
                  itemBuilder: (ctx, index) {
                    return LangCards(
                      name: provider.languages[index]['name'].toString(),
                      native: provider.languages[index]['native'].toString(),
                      symbol: provider.languages[index]['symbol'].toString(),
                      langCode: provider.languages[index]['langCode']
                          .toString(),
                      langCountry: provider.languages[index]['langCountry']
                          .toString(),
                      context: ctx,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class LangCards extends StatelessWidget {
  final String name;
  final String native;
  final String symbol;
  final String langCode;
  final String langCountry;

  final BuildContext context;

  LangCards({
    required this.name,
    required this.native,
    required this.symbol,
    required this.langCode,
    required this.langCountry,
    required this.context,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<LanguagePageProvider>().changeLanguage(
          langCode,
          langCountry,
        );
      },
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: context.read<LanguagePageProvider>().currLangCode == langCode
              ? MyAppColors.color3
              : MyAppColors.color2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyAppColors.color1, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(name, style: AppTextStyles.heading6),
                  Text(native, style: AppTextStyles.heading7),
                ],
              ),
              Text(symbol, style: AppTextStyles.heading6),
            ],
          ),
        ),
      ),
    );
  }
}
