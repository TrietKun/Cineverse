import 'package:flutter/material.dart';

/// A grouped container for settings rows.
///
/// Renders a translucent card with rounded corners and thin border, inserting
/// [Divider] widgets automatically between each child.
class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key,
    required this.children,
    this.margin,
  });

  /// The setting rows to display inside the card.
  final List<Widget> children;

  /// Outer margin around the card.
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 0.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: _buildChildrenWithDividers(),
        ),
      ),
    );
  }

  List<Widget> _buildChildrenWithDividers() {
    if (children.isEmpty) return const [];

    final result = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      result.add(children[i]);
      if (i < children.length - 1) {
        result.add(
          Divider(
            height: 0.5,
            thickness: 0.5,
            color: Colors.white.withValues(alpha: 0.06),
            indent: 16,
            endIndent: 16,
          ),
        );
      }
    }
    return result;
  }
}
