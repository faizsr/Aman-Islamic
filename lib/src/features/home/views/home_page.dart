import 'package:aman_mobile/src/core/common/empty_sliver_appbar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          const EmptySliverAppbar(),
          SliverToBoxAdapter(child: SizedBox(height: topPadding)),
        ],
        body: const Center(
          child: Text('Home Page'),
        ),
      ),
    );
  }
}
