import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';

/// A single row inside a [SettingsCard].
///
/// Displays a leading icon in a coloured circle, a label with an optional
/// description, and a trailing widget (toggle, chevron, value text, etc.).
class SettingRow extends StatelessWidget {
  const SettingRow({
    super.key,
    required this.icon,
    required this.label,
    this.description,
    this.trailing,
    this.onTap,
    this.iconBg,
    this.isDanger = false,
  });

  /// The icon displayed in the leading circle.
  final IconData icon;

  /// Primary label text.
  final String label;

  /// Optional secondary description text below the label.
  final String? description;

  /// Widget displayed at the trailing edge (toggle, chevron, text, ...).
  final Widget? trailing;

  /// Called when the entire row is tapped.
  final VoidCallback? onTap;

  /// Background colour for the icon circle. Falls back to a translucent white.
  final Color? iconBg;

  /// When true the label is rendered in crimson to indicate a destructive
  /// action (e.g. logout, delete account).
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // -- Leading icon
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg ?? Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 16,
                  color: isDanger ? AppColors.crimson : Colors.white,
                ),
              ),
              const SizedBox(width: 12),

              // -- Label & description
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isDanger ? AppColors.crimson : Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (description != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        description!,
                        style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.45),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),

              // -- Trailing widget
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
