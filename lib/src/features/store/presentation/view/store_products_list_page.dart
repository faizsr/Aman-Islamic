import 'package:aman_mobile/src/features/store/presentation/widgets/store_page_appbar.dart';
import 'package:aman_mobile/src/features/store/presentation/widgets/store_product_card.dart';
import 'package:flutter/material.dart';

class StoreProductsListPage extends StatelessWidget {
  const StoreProductsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: const StorePageAppbar(),
        body: TabBarView(
          children: List.generate(
            6,
            (index) => SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
              child: Wrap(
                spacing: 16,
                runSpacing: 24,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: List.generate(
                  10,
                  (index) => const ProductCard(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
