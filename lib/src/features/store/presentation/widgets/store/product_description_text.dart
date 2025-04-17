import 'package:aman_mobile/src/core/utils/constants/app_constants.dart';
import 'package:aman_mobile/src/features/store/data/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductDescriptionText extends StatefulWidget {
  const ProductDescriptionText({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  State<ProductDescriptionText> createState() => _ProductDescriptionTextState();
}

class _ProductDescriptionTextState extends State<ProductDescriptionText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Item description',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .color!
                    .withValues(alpha: 0.7),
                fontFamily: sfPro,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          _isExpanded || widget.product.description.length <= 150
              ? widget.product.description
              : "${widget.product.description.substring(0, 150)}...",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontFamily: sfPro),
        ),
        const SizedBox(height: 8),
        if (widget.product.description.length > 150)
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Text(
              _isExpanded ? 'View Less' : 'View More',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .color!
                        .withValues(alpha: 0.5),
                    decoration: TextDecoration.underline,
                    decorationColor: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .color!
                        .withValues(alpha: 0.4),
                    fontFamily: sfPro,
                  ),
            ),
          ),
      ],
    );
  }
}
