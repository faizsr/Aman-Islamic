import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/salah/how_to_pray_salah_section.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/salah/salah_visual_instructions_sections.dart';
import 'package:aman_mobile/src/features/prayer/presentation/widgets/salah/step_by_step_card.dart';
import 'package:flutter/material.dart';

class SalahView extends StatelessWidget {
  const SalahView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        vSpace20,
        StepByStepCard(),
        vSpace40,
        HowToPraySalah(),
        vSpace20,
        SalahVisualInstructions(),
        vSpace20,
      ],
    );
  }
}
