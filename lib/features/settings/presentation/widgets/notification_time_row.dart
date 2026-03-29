import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays a notification quiet-hours time range (e.g. "8:00 - 21:00")
/// and opens a bottom sheet with two hour dropdowns when tapped.
class NotificationTimeRow extends StatelessWidget {
  const NotificationTimeRow({
    super.key,
    required this.startHour,
    required this.endHour,
    required this.onChanged,
  });

  /// Start hour (0-23).
  final int startHour;

  /// End hour (0-23).
  final int endHour;

  /// Called with the new (start, end) hour pair.
  final void Function(int start, int end) onChanged;

  static const _gold = Color(0xFFC8A96E);
  static const _darkInk = Color(0xFF1C1C2E);
  String _formatHour(int h) => '${h.toString().padLeft(2, '0')}:00';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showTimePicker(context),
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Icon(
            Icons.schedule_rounded,
            size: 18,
            color: _gold.withValues(alpha: 0.60),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Notification hours',
              style: GoogleFonts.dmSans(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.70),
              ),
            ),
          ),
          Text(
            '${_formatHour(startHour)} \u2013 ${_formatHour(endHour)}',
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _gold,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: _gold.withValues(alpha: 0.40),
          ),
        ],
      ),
    );
  }

  void _showTimePicker(BuildContext context) {
    int tempStart = startHour;
    int tempEnd = endHour;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _darkInk,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle
                    Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'Notification Hours',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Choose when you want to receive notifications',
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.45),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Dropdowns row
                    Row(
                      children: [
                        Expanded(
                          child: _HourDropdown(
                            label: 'From',
                            value: tempStart,
                            onChanged: (v) {
                              setModalState(() => tempStart = v);
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '\u2013',
                            style: GoogleFonts.dmSans(
                              fontSize: 20,
                              color: _gold,
                            ),
                          ),
                        ),
                        Expanded(
                          child: _HourDropdown(
                            label: 'To',
                            value: tempEnd,
                            onChanged: (v) {
                              setModalState(() => tempEnd = v);
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Confirm button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          onChanged(tempStart, tempEnd);
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _gold,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Confirm',
                          style: GoogleFonts.dmSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _HourDropdown extends StatelessWidget {
  const _HourDropdown({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  static const _gold = Color(0xFFC8A96E);
  static const _darkSurface = Color(0xFF252538);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.45),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: _darkSurface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _gold.withValues(alpha: 0.20),
              width: 0.5,
            ),
          ),
          child: DropdownButton<int>(
            value: value,
            isExpanded: true,
            underline: const SizedBox.shrink(),
            dropdownColor: _darkSurface,
            icon: Icon(
              Icons.arrow_drop_down_rounded,
              color: _gold.withValues(alpha: 0.60),
            ),
            style: GoogleFonts.dmSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            items: List.generate(24, (h) {
              final text = '${h.toString().padLeft(2, '0')}:00';
              return DropdownMenuItem<int>(
                value: h,
                child: Text(text),
              );
            }),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ],
    );
  }
}
