import 'package:flutter/material.dart';

final class ExpandablePageView extends StatefulWidget {
  final List<Widget> children;
  final void Function(int)? onPageChanged;
  final int initialPage;

  const ExpandablePageView({
    super.key,
    this.onPageChanged,
    required this.children,
    required this.initialPage,
  });

  @override
  State<ExpandablePageView> createState() => _ExpandablePageViewState();
}

final class _ExpandablePageViewState extends State<ExpandablePageView>
    with TickerProviderStateMixin {
  final now = DateTime.now();
  late List _reportedChildrenHeights;
  late PageController _pageController;
  int _currentPage = 0;

  double get _currentHeight => _reportedChildrenHeights[_currentPage];

  @override
  void initState() {
    _currentPage = widget.initialPage;
    _reportedChildrenHeights = List.filled(widget.children.length, 0.0);
    _pageController = PageController(initialPage: _currentPage);
    _pageController.addListener(() {
      final newPage = _pageController.page?.round();
      if (_currentPage != newPage && newPage != null) {
        _currentPage = newPage;
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      curve: Curves.easeInOutCubic,
      duration: const Duration(milliseconds: 100),
      tween: Tween<double>(
        begin: _reportedChildrenHeights[0],
        end: _currentHeight,
      ),
      builder: (context, value, child) => SizedBox(
        height: value,
        child: child,
      ),
      child: PageView(
        controller: _pageController,
        onPageChanged: widget.onPageChanged,
        children: _sizeReportingChildren,
      ),
    );
  }

  List<Widget> get _sizeReportingChildren =>
      widget.children.indexed.map((entry) {
        final (index, child) = entry;

        return OverflowBox(
          minHeight: 0,
          maxHeight: double.infinity,
          alignment: Alignment.topCenter,
          child: SizeReportingWidget(
            onSizeChange: (size) {
              _reportedChildrenHeights[index] = size.height;
              setState(() {});
            },
            child: child,
          ),
        );
      }).toList();
}

final class SizeReportingWidget extends StatefulWidget {
  final Widget child;
  final ValueChanged<Size> onSizeChange;

  const SizeReportingWidget({
    super.key,
    required this.child,
    required this.onSizeChange,
  });

  @override
  State<SizeReportingWidget> createState() => _SizeReportingWidgetState();
}

final class _SizeReportingWidgetState extends State<SizeReportingWidget> {
  Size? _oldSize;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifySize());
    return widget.child;
  }

  void _notifySize() {
    final size = context.size;
    if (_oldSize != size) {
      _oldSize = size;
      if (size != null) {
        widget.onSizeChange(size);
      }
    }
  }
}
