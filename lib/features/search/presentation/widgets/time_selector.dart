import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../domain/search_form_state.dart';

class TimeSelector extends StatelessWidget {
  const TimeSelector({
    super.key,
    required this.timeMode,
    required this.dateTime,
    required this.onTimeModeChanged,
    required this.onDateTimeChanged,
    required this.onNow,
  });

  final TimeMode timeMode;
  final DateTime? dateTime;
  final ValueChanged<TimeMode> onTimeModeChanged;
  final ValueChanged<DateTime> onDateTimeChanged;
  final VoidCallback onNow;

  Future<void> _pickDateTime(BuildContext context) async {
    final now = DateTime.now();
    final initial = dateTime ?? now;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date == null || !context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return;
    onDateTimeChanged(
      DateTime(date.year, date.month, date.day, time.hour, time.minute),
    );
  }

  bool _isToday(DateTime dt) {
    final now = DateTime.now();
    return dt.year == now.year && dt.month == now.month && dt.day == now.day;
  }

  String _formatDateTime(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    final day = _isToday(dt) ? 'Heute' : '${two(dt.day)}.${two(dt.month)}.';
    return '$day, ${two(dt.hour)}:${two(dt.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: colors.chip,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            children: [
              for (final entry in {
                TimeMode.departure: 'Ab',
                TimeMode.arrival: 'An',
              }.entries)
                _Segment(
                  label: entry.value,
                  selected: timeMode == entry.key,
                  colors: colors,
                  onTap: () => onTimeModeChanged(entry.key),
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: InkWell(
            onTap: () => _pickDateTime(context),
            borderRadius: BorderRadius.circular(11),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border.all(color: colors.line2),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dateTime == null
                        ? 'Heute, ${_nowLabel()}'
                        : _formatDateTime(dateTime!),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: colors.text,
                    ),
                  ),
                  if (dateTime == null)
                    const Text(
                      'Jetzt',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF0071B8),
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: onNow,
                      child: const Text(
                        'Jetzt',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF0071B8),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _nowLabel() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(now.hour)}:${two(now.minute)}';
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final AppColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? colors.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: selected ? colors.text : colors.text2,
          ),
        ),
      ),
    );
  }
}
