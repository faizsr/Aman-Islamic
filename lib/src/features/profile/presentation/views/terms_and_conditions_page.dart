import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:url_launcher/url_launcher.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Terms & Conditions',
        borderLight: true,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: FutureBuilder(
        future: rootBundle.loadString(AppAssets.termsAndCondtions),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Markdown(
              data: snapshot.data!,
              onTapLink: (text, href, title) {
                if (href != null && href.isNotEmpty) {
                  launchUrl(Uri.parse(href));
                }
              },
              styleSheet: buildSheetStyle(),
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
