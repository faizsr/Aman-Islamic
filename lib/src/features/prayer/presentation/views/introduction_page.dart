import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/utils/constants/app_assets.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

enum IntroductionType { hajj, umrah }

class IntroductionPage extends StatelessWidget {
  const IntroductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final type = Get.arguments as IntroductionType;
    final isHajj = type == IntroductionType.hajj;

    return Scaffold(
      appBar: CustomAppbar(
        title: isHajj ? 'Introduction to Hajj' : 'Introduction to Ummrah',
        borderLight: true,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: FutureBuilder(
        future: rootBundle.loadString(
          isHajj ? AppAssets.introToHajj : AppAssets.introToUmrah,
        ),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return MarkdownWidget(
              data: snapshot.data!,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(16, 8, 16, 20),
              config: MarkdownConfig(configs: buildConfigList(context)),
            );
          }
          return Center(
            child: Text('Not found ${snapshot.error}'),
          );
        },
      ),
    );
  }

  List<WidgetConfig> buildConfigList(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return [
      LinkConfig(
        style: theme.bodyMedium!.copyWith(
          color: Color(0xff0969da),
          fontFamily: sfPro,
        ),
        onTap: (value) => launchUrl(Uri.parse(value)),
      ),
      PConfig(textStyle: theme.bodyMedium!.copyWith(fontFamily: sfPro)),
      H1Config(
        style: theme.headlineSmall!.copyWith(
          fontWeight: FontWeight.w600,
          fontFamily: sfPro,
        ),
      ),
      H2Config(style: theme.titleLarge!.copyWith(fontFamily: sfPro)),
      H3Config(
        style: theme.titleMedium!.copyWith(
          fontWeight: FontWeight.w600,
          fontFamily: sfPro,
        ),
      ),
      H4Config(style: theme.bodyLarge!.copyWith(fontFamily: sfPro)),
      H5Config(style: theme.bodyLarge!.copyWith(fontFamily: sfPro)),
      H6Config(style: theme.bodyLarge!.copyWith(fontFamily: sfPro)),
      PreConfig(textStyle: theme.bodyMedium!.copyWith(fontFamily: sfPro)),
    ];
  }
}
