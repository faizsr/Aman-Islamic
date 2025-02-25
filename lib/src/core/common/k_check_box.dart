import 'package:aman_mobile/src/core/styles/app_colors.dart';
import 'package:aman_mobile/src/core/utils/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class KCheckBox extends StatefulWidget {
  const KCheckBox({
    super.key,
    this.check = false,
    this.disableGesture = false,
  });

  final bool check;
  final bool disableGesture;

  @override
  State<KCheckBox> createState() => _KCheckBoxState();
}

class _KCheckBoxState extends State<KCheckBox> {
  bool isCheck = false;

  @override
  void initState() {
    isCheck = widget.check;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: !widget.disableGesture
          ? () {
              isCheck = !isCheck;
              setState(() {});
            }
          : null,
      child: Container(
        color: AppColors.transparent,
        padding: EdgeInsets.all(8),
        child: Container(
          height: 18,
          width: 18,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.darkGreen,
            borderRadius: BorderRadius.circular(6),
          ),
          child: isCheck
              ? Iconify(AppIcons.check, size: 16)
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
