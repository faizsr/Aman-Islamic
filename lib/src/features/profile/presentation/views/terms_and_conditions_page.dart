import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:url_launcher/url_launcher.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: FutureBuilder(
        future: rootBundle.loadString(AppAssets.termsAndCondtions),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Markdown(
              data: snapshot.data!,
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              onTapLink: (text, href, title) {
                if (href != null && href.isNotEmpty) {
                  launchUrl(Uri.parse(href));
                }
              },
              styleSheet: MarkdownStyleSheet(
                h2Padding: EdgeInsets.only(top: 16),
                h3Padding: EdgeInsets.only(top: 4),
              ),
            );
          }
          return Center(
            child: Text('Not found ${snapshot.error}'),
          );
        },
      ),
    );
  }
}
