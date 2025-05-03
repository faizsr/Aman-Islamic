import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';

class MenstrualGuideDetailPage extends StatelessWidget {
  const MenstrualGuideDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    final title = arguments['title'];
    final image = arguments['image'];
    final data = arguments['data'];

    return Scaffold(
      appBar: CustomAppbar(
        title: title,
        border: true,
        borderLight: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: FutureBuilder(
        future: rootBundle.loadString(data),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
                Markdown(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  data: snapshot.data!,
                  styleSheet: buildSheetStyle(),
                ),
              ],
            );
          }
          return Center(
            child: Text('Not found ${snapshot.error}'),
          );
        },
      ),
    );
  }

  MarkdownStyleSheet buildSheetStyle() {
    final style = TextStyle(fontFamily: sfPro);
    return MarkdownStyleSheet(
      blockSpacing: 12,
      h3Padding: EdgeInsets.only(top: 12),
      a: style,
      p: style.copyWith(
        color: AppColors.darkGreen,
      ),
      h1: style.copyWith(
        fontWeight: FontWeight.w600,
      ),
      h2: style,
      h3: style.copyWith(
        fontWeight: FontWeight.w600,
      ),
      h4: style,
      h5: style,
      h6: style,
      listBullet: style,
    );
  }
}
