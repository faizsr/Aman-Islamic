import 'package:aman_mobile/src/core/common/custom_appbar.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:flutter/material.dart';

class MoulidPage extends StatelessWidget {
  const MoulidPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Moulid',
        border: false,
        centerTitle: true,
        bgColor: Theme.of(context).primaryColor,
      ),
      body: SfPdfViewer.asset('assets/pdf/moulid.pdf'),
    );
  }
}
