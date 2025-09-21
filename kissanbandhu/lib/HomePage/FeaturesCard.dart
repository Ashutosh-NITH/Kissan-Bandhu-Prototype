import 'package:flutter/material.dart';

import '../utility/utility.dart';

class FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback ontap;

  FeatureCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.ontap,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.15,
        width: MediaQuery.of(context).size.width * 0.9,
        decoration: BoxDecoration(
          color: MyAppColors.color2,
          borderRadius: BorderRadius.circular(
            MediaQuery.of(context).size.width * 0.02,
          ),
          border: Border.all(color: MyAppColors.color1, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(title, style: AppTextStyles.heading3),
                    SizedBox(height: 10),
                    Text(subtitle, style: AppTextStyles.subheading4),
                    // Align(
                    //   alignment: Alignment.bottomLeft,
                    //   child: Transform.rotate(
                    //     angle: -0.5,
                    //     child: FaIcon(
                    //       size: 30,
                    //       FontAwesomeIcons.circleArrowRight,
                    //       color: MyAppColors.color1,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Image(
                image: AssetImage(imagePath),
                height: MediaQuery.of(context).size.height * 0.13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
