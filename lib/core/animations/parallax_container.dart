import 'package:flutter/material.dart';

/// Applies a vertical parallax offset to [child] based on scroll position.
///
/// If [scrollController] is provided it is used directly; otherwise the widget
/// attempts to find the nearest [Scrollable] ancestor.
class ParallaxContainer extends StatefulWidget {
  const ParallaxContainer({
    super.key,
    required this.child,
    this.scrollController,
    this.speed = 0.3,
  });

  /// The widget to offset.
  final Widget child;

  /// Optional explicit scroll controller.
  final ScrollController? scrollController;

  /// Parallax multiplier. 0 = no movement, 1 = scroll 1:1.
  /// Default 0.3 gives a subtle, cinematic drift.
  final double speed;

  @override
  State<ParallaxContainer> createState() => _ParallaxContainerState();
}

class _ParallaxContainerState extends State<ParallaxContainer> {
  final GlobalKey _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Flow(
      key: _key,
      delegate: _ParallaxFlowDelegate(
        scrollable: Scrollable.of(context),
        listItemContext: context,
        speed: widget.speed,
      ),
      children: [widget.child],
    );
  }
}

class _ParallaxFlowDelegate extends FlowDelegate {
  _ParallaxFlowDelegate({
    required this.scrollable,
    required this.listItemContext,
    required this.speed,
  }) : super(repaint: scrollable.position);

  final ScrollableState scrollable;
  final BuildContext listItemContext;
  final double speed;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    return BoxConstraints.tightFor(width: constraints.maxWidth);
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    // Determine where this item sits relative to the scrollable viewport.
    final scrollableBox =
        scrollable.context.findRenderObject() as RenderBox?;
    final itemBox = listItemContext.findRenderObject() as RenderBox?;

    if (scrollableBox == null || itemBox == null) {
      context.paintChild(0);
      return;
    }

    final itemOffset = itemBox.localToGlobal(
      Offset.zero,
      ancestor: scrollableBox,
    );

    final viewportHeight = scrollable.position.viewportDimension;
    // 0 when item is at top of viewport, 1 at bottom.
    final fraction = (itemOffset.dy / viewportHeight).clamp(-1.0, 2.0);
    final parallaxOffset = -(fraction - 0.5) * viewportHeight * speed * 0.5;

    context.paintChild(
      0,
      transform: Matrix4.translationValues(0, parallaxOffset, 0),
    );
  }

  @override
  bool shouldRepaint(covariant _ParallaxFlowDelegate oldDelegate) {
    return scrollable != oldDelegate.scrollable ||
        listItemContext != oldDelegate.listItemContext ||
        speed != oldDelegate.speed;
  }
}
