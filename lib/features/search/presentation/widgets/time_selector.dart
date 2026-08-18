import 'package:flutter/material.dart';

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

  String _formatDateTime(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(dt.day)}.${two(dt.month)}. ${two(dt.hour)}:${two(dt.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SegmentedButton<TimeMode>(
          segments: const [
            ButtonSegment(value: TimeMode.departure, label: Text('Ab')),
            ButtonSegment(value: TimeMode.arrival, label: Text('An')),
          ],
          selected: {timeMode},
          onSelectionChanged: (selection) =>
              onTimeModeChanged(selection.first),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton(
            onPressed: () => _pickDateTime(context),
            child: Text(
              dateTime == null ? 'Jetzt' : _formatDateTime(dateTime!),
            ),
          ),
        ),
        if (dateTime != null)
          TextButton(
            onPressed: onNow,
            child: const Text('Jetzt'),
          ),
      ],
    );
  }
}
