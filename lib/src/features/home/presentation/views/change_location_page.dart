import 'dart:async';

import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/common/k_circular_loading.dart';
import 'package:aman_mobile/src/core/common/k_search_field.dart';
import 'package:aman_mobile/src/core/common/k_text_button.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:aman_mobile/src/features/home/data/models/location_model.dart';
import 'package:aman_mobile/src/features/home/presentation/controllers/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangeLocationPage extends StatefulWidget {
  const ChangeLocationPage({super.key});

  @override
  State<ChangeLocationPage> createState() => _ChangeLocationPageState();
}

class _ChangeLocationPageState extends State<ChangeLocationPage> {
  final locationCtlr = Get.find<LocationController>();
  bool isEmpty = true;
  Timer? _debounce;

  void onSearch(String val) {
    if (_debounce?.isActive ?? false) {
      _debounce?.cancel();
    }
    _debounce = Timer(const Duration(milliseconds: 200), () {
      if (val.isNotEmpty) locationCtlr.search(val);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = locationCtlr.isLoading.value;

      return Stack(
        children: [
          GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Scaffold(
              appBar: CustomAppbar(
                title: 'Select Location',
                borderLight: true,
                bgColor: Theme.of(context).primaryColor,
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      spacing: 16,
                      children: [
                        KSearchField(
                          autofocus: false,
                          onChanged: onSearch,
                        ),
                        buildCurrentLocationTile(context),
                      ],
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: locationCtlr.sQuery.isEmpty ? 0 : 1,
                    duration: Duration(milliseconds: 300),
                    child: buildSearchResultTitle(context),
                  ),
                  Expanded(
                    child: AnimatedOpacity(
                      opacity: locationCtlr.sQuery.isEmpty ? 0 : 1,
                      duration: Duration(milliseconds: 300),
                      child: buildSearchResultView(locationCtlr),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isLoading)
            Container(
              color: AppColors.green.withValues(alpha: 0.2),
              child: KCircularLoading(color: AppColors.green),
            ),
        ],
      );
    });
  }

  SizedBox buildCurrentLocationTile(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: KTextButton(
        icon: AppIcons.location2,
        iconSize: 24,
        label: 'Use Current Location',
        iconColor: Theme.of(context).textTheme.labelLarge!.color,
        labelWeight: FontWeight.normal,
        padding: EdgeInsets.all(8),
        alignment: Alignment.centerLeft,
        onPressed: () async {
          final locationCtlr = Get.find<LocationController>();
          await locationCtlr.getCurrent();
          Get.back();
        },
      ),
    );
  }

  Container buildSearchResultTitle(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.lightGreen.withValues(alpha: 0.1),
      padding: const EdgeInsets.fromLTRB(12, 8, 0, 8),
      child: Text(
        'Search Results',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.lightGreen),
      ),
    );
  }

  Widget buildSearchResultView(LocationController locationCtlr) {
    return Obx(() {
      return ListView.separated(
        padding: EdgeInsets.fromLTRB(0, 4, 0, 4),
        itemCount: locationCtlr.searchResults.length,
        separatorBuilder: (context, index) => vSpace2,
        itemBuilder: (context, index) {
          final location = locationCtlr.searchResults[index];
          String title = [
            location.place,
            location.street,
            location.district,
            location.locality,
            location.region,
            location.country,
          ].firstWhere((e) => e.isNotEmpty, orElse: () => '');

          String subtitle = [
            location.street,
            location.locality,
            location.district,
            location.region,
            location.country
          ].where((e) => e.isNotEmpty).join(', ');

          return buildResultTile(title, subtitle, context, location);
        },
      );
    });
  }

  Widget buildResultTile(
    String title,
    String subtitle,
    BuildContext context,
    LocationModel location,
  ) {
    return InkWell(
      onTap: () async {
        final locationCtlr = Get.find<LocationController>();
        await locationCtlr.getTimezone(location.latitude, location.longitude);
        Get.back();
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            vSpace2,
            Text(
              subtitle,
              maxLines: 1,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.lightGreen),
            ),
          ],
        ),
      ),
    );
  }
}
