import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_colors.dart';
import '../../../core/csv/csv_export_row.dart';
import '../../../core/csv/csv_exporter.dart';
import '../../../core/database/app_database.dart';
import '../../../core/journey/journey_providers.dart';
import '../../../core/journey/journey_with_legs.dart';
import '../../../core/settings/settings_providers.dart';
import '../../search/presentation/widgets/transfer_speed_selector.dart';

/// Einstellungen (spec 4.8): default transfer speed, language, CSV
/// export. Auto-Backup (platform-specific) is explicitly deferred until
/// after manual export per the spec.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _exporting = false;

  Future<void> _exportCsv() async {
    setState(() => _exporting = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repo = ref.read(journeyRepositoryProvider);
      final journeys = await repo.listJourneys();
      final rows = <CsvExportRow>[];
      for (final journey in journeys) {
        final legs = await repo.legsFor(journey.id, JourneyLegRole.actual);
        rows.add(CsvExportRow.fromJourneyWithLegs(JourneyWithLegs(journey, legs)));
      }
      final bytes = buildCsvBytes(rows);
      final now = DateTime.now();
      final fileName = 'traintracker_export_'
          '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}'
          '.csv';

      final uri = await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'text/csv',
      );

      if (!mounted) return;
      if (uri == null) {
        messenger.showSnackBar(const SnackBar(content: Text('Export abgebrochen.')));
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text('${rows.length} Fahrten exportiert.')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text('Export fehlgeschlagen: $e')));
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final transferSpeed = ref.watch(defaultTransferSpeedProvider);
    final localeOverride = ref.watch(localeOverrideProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 6, 0, 16),
              child: Text(
                'Einstellungen',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  color: colors.text,
                ),
              ),
            ),
            _SectionLabel('UMSTEIGE-TEMPO', colors),
            const SizedBox(height: 9),
            TransferSpeedSelector(
              value: transferSpeed,
              onChanged: (speed) =>
                  ref.read(defaultTransferSpeedProvider.notifier).set(speed),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Gilt als Vorgabe für neue Suchen und für die Anschluss-Ampel '
                'der aktiven Fahrt.',
                style: TextStyle(fontSize: 11.5, color: colors.text3),
              ),
            ),
            const SizedBox(height: 22),
            _SectionLabel('SPRACHE', colors),
            const SizedBox(height: 9),
            _LanguageSelector(
              value: localeOverride?.languageCode,
              onChanged: (code) => ref
                  .read(localeOverrideProvider.notifier)
                  .set(code == null ? null : Locale(code)),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Bereits neu gebaute Bereiche folgen dieser Einstellung; der '
                'grösste Teil der App ist bisher fest auf Deutsch.',
                style: TextStyle(fontSize: 11.5, color: colors.text3),
              ),
            ),
            const SizedBox(height: 22),
            _SectionLabel('DATEN', colors),
            const SizedBox(height: 9),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.text,
                  foregroundColor: colors.onFern,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                onPressed: _exporting ? null : _exportCsv,
                child: _exporting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Als CSV exportieren'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Der Zielort wird über den System-Dialog gewählt — Google '
                'Drive und iCloud Drive stehen dort gleichermassen als Ziel '
                'zur Verfügung.',
                style: TextStyle(fontSize: 11.5, color: colors.text3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label, this.colors);

  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.2,
        color: colors.text3,
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({required this.value, required this.onChanged});

  /// null means "System".
  final String? value;
  final ValueChanged<String?> onChanged;

  static const _options = [null, 'de', 'en'];

  String _label(String? code) => switch (code) {
        null => 'System',
        'de' => 'Deutsch',
        'en' => 'Englisch',
        final other => other,
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: colors.chip, borderRadius: BorderRadius.circular(11)),
      child: Row(
        children: [
          for (final option in _options)
            Expanded(
              child: InkWell(
                onTap: () => onChanged(option),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: value == option ? colors.surface : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _label(option),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: value == option ? colors.text : colors.text2,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
