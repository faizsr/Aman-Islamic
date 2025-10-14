import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/quran_layout_list.dart';
import 'package:aman_mobile/src/features/quran/presentation/widgets/surah_list_view.dart';
import 'package:flutter/material.dart';

class QuranLayoutEditorPage extends StatelessWidget {
  const QuranLayoutEditorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Quran Layout',
        bgColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          QuranLayoutList(),
          Container(
            width: double.infinity,
            color: AppColors.teal.withValues(alpha: 0.2),
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Text('Preview'),
          ),
          Expanded(child: SurahListView(audio: false)),
        ],
      ),
    );
  }
}
