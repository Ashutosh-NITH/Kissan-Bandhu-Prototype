import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import '../LanguagePage/LanguagePageUI.dart';
import '../LeafScanPage/LeafScanPage.dart';
import '../utility/utility.dart';
import 'FeaturesCard.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyAppColors.color2,

      body: Column(
        children: [
          Container(
            color: MyAppColors.color3,
            height: MediaQuery.of(context).size.height * 0.050,
          ),
          Container(
            color: MyAppColors.color3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Image(
                    image: AssetImage('assets/images/review.png'),
                    height: 30,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => LanguagePage()),
                    );
                  },
                  child: Row(
                    children: [
                      Text("Language".tr, style: AppTextStyles.subheading3),
                      FaIcon(
                        FontAwesomeIcons.angleDown,
                        color: MyAppColors.color1,
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: MyAppColors.color3,
            height: MediaQuery.of(context).size.height * 0.008,
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.008),

          Image(image: AssetImage("assets/images/1.png"), height: 100),
          Text(
            "We’re here to guide you every step of the way.".tr,
            style: AppTextStyles.heading6,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // feature 1 -> chatbot
                  FeatureCard(
                    title: "ChatBot".tr,
                    subtitle:
                        "Ask any farming question in your own language.".tr,
                    imagePath: 'assets/images/ChatBot.png',
                    ontap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "We are working on it".tr,
                                  style: AppTextStyles.heading2,
                                ),
                                Image(
                                  image: AssetImage(
                                    'assets/images/gardening.png',
                                  ),
                                  height:
                                      MediaQuery.of(context).size.width * 0.4,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 20),

                  // feature 2 -> image based crop disease detection
                  FeatureCard(
                    title: "Leaf Scan".tr,
                    subtitle: "Detect crop diseases using images.".tr,
                    imagePath: 'assets/images/wheat1.png',
                    ontap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => PredictionPage(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),

                  // feature 3 -> fertiliser guidance
                  FeatureCard(
                    title: "Fertiliser".tr,
                    subtitle:
                        "Get advice on the right fertilisers for your crops."
                            .tr,
                    imagePath: 'assets/images/chemical.png',
                    ontap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "We are working on it".tr,
                                  style: AppTextStyles.heading2,
                                ),
                                Image(
                                  image: AssetImage(
                                    'assets/images/gardening.png',
                                  ),
                                  height:
                                      MediaQuery.of(context).size.width * 0.4,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 20),

                  // feature 4 -> crop yield prediction
                  FeatureCard(
                    title: "Crop Yield".tr,
                    subtitle: "Predict Your Crop production.".tr,
                    imagePath: 'assets/images/wheat.png',
                    ontap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "We are working on it".tr,
                                  style: AppTextStyles.heading2,
                                ),
                                Image(
                                  image: AssetImage(
                                    'assets/images/gardening.png',
                                  ),
                                  height:
                                      MediaQuery.of(context).size.width * 0.4,
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
