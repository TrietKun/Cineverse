import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Profile card displayed at the top of the settings page.
///
/// Shows the user's avatar (with gradient background and gold border),
/// name, email, and a "TMDb Pro" badge.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    this.name,
    this.email,
    this.avatarUrl,
    this.onTap,
  });

  /// Display name shown as the primary label.
  final String? name;

  /// Email address shown below the name.
  final String? email;

  /// Optional network URL for the avatar image.
  final String? avatarUrl;

  /// Called when the entire card is tapped.
  final VoidCallback? onTap;

  // -- Design tokens (self-contained) --
  static const _gold = Color(0xFFC8A96E);
  static const _gradientStart = Color(0xFF2D1B69);
  static const _gradientEnd = Color(0xFF11998E);

  String _initials() {
    final n = name ?? '';
    if (n.isEmpty) return '?';
    final parts = n.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return n[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _gold.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _gold.withValues(alpha: 0.25),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            // -- Avatar with gold ring --
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _gold, width: 2),
              ),
              child: CircleAvatar(
                radius: 27,
                backgroundImage:
                    avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                backgroundColor: Colors.transparent,
                child: avatarUrl == null
                    ? Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [_gradientStart, _gradientEnd],
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _initials(),
                          style: GoogleFonts.dmSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      )
                    : null,
              ),
            ),

            const SizedBox(width: 14),

            // -- Name + Email --
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name ?? 'Guest',
                    style: GoogleFonts.dmSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (email != null && email!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      email!,
                      style: GoogleFonts.dmSans(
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

            const SizedBox(width: 10),

            // -- TMDb Pro badge --
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _gold,
                  width: 0.5,
                ),
              ),
              child: Text(
                'TMDb Pro',
                style: GoogleFonts.dmSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: _gold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
