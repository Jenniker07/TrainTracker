import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_colors.dart';
import '../../../core/transfer_speed.dart';
import '../../search/application/search_form_controller.dart';
import '../../search/domain/search_form_state.dart';
import '../application/connection_list_providers.dart';
import 'widgets/connection_row.dart';

class ConnectionListScreen extends ConsumerStatefulWidget {
  const ConnectionListScreen({super.key});

  @override
  ConsumerState<ConnectionListScreen> createState() =>
      _ConnectionListScreenState();
}

class _ConnectionListScreenState extends ConsumerState<ConnectionListScreen> {
  final _scrollController = ScrollController();

  // Flutter can dispatch a zero-delta ScrollUpdateNotification purely from
  // initial layout (no user input at all), which previously triggered an
  // unwanted extra page load in each direction on every search. Requiring
  // a real drag to have started first rules that out.
  bool _userHasDragged = false;

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification &&
        notification.dragDetails != null) {
      _userHasDragged = true;
    }
    if (!_userHasDragged) return false;
    if (notification is! ScrollUpdateNotification) return false;
    final metrics = notification.metrics;
    if (!metrics.hasContentDimensions) return false;

    final controller = ref.read(planResultsProvider.notifier);
    if (metrics.pixels >= metrics.maxScrollExtent - 200) {
      controller.loadNext();
    }
    if (metrics.pixels <= 200) {
      final oldExtent = metrics.maxScrollExtent;
      controller.loadPrevious().then((_) {
        if (!_scrollController.hasClients) return;
        final newExtent = _scrollController.position.maxScrollExtent;
        final delta = newExtent - oldExtent;
        if (delta > 0) {
          _scrollController.jumpTo(_scrollController.position.pixels + delta);
        }
      });
    }
    return false;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String _formatQueryTime(SearchFormState formState) {
    final dateTime = formState.dateTime ?? DateTime.now();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final prefix = formState.timeMode == TimeMode.arrival ? 'an' : 'ab';
    final time = '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';

    if (date == today) return 'Heute, $prefix $time';
    if (date == today.add(const Duration(days: 1))) return 'Morgen, $prefix $time';
    return '${_weekdayNames[date.weekday - 1]}, '
        '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}., $prefix $time';
  }

  String _tempoLabel(TransferSpeed transferSpeed) => switch (transferSpeed) {
        TransferSpeed.slow => 'Langsam',
        TransferSpeed.fast => 'Schnell',
        TransferSpeed.normal => 'Normal',
      };

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(planResultsProvider);
    final formState = ref.watch(searchFormProvider);
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Verbindungen')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(
                        formState.from?.name ?? '',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                          color: colors.text,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '→',
                        style: TextStyle(fontSize: 18, color: colors.text3),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        formState.to?.name ?? '',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                          color: colors.text,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatQueryTime(formState),
                      style: TextStyle(fontSize: 12.5, color: colors.text2),
                    ),
                    Text(
                      'Umsteigen: ${_tempoLabel(formState.transferSpeed)}',
                      style: TextStyle(fontSize: 12.5, color: colors.text2),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 1, color: colors.line2),
          Expanded(
            child: resultsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Fehler bei der Verbindungssuche: $error'),
                ),
              ),
              data: (results) {
                if (results.itineraries.isEmpty) {
                  return const Center(
                    child: Text('Keine Verbindungen gefunden.'),
                  );
                }
                final items = <Widget>[
                  _EdgeIndicator(
                    loading: results.loadingPrevious,
                    label: '↑ Frühere Verbindungen',
                    colors: colors,
                  ),
                ];
                DateTime? lastDate;
                for (final itinerary in results.itineraries) {
                  final local = itinerary.startTime.toLocal();
                  final date = DateTime(local.year, local.month, local.day);
                  if (lastDate == null || date != lastDate) {
                    items.add(_DateHeader(date: date, colors: colors));
                  }
                  items.add(ConnectionRow(itinerary: itinerary));
                  lastDate = date;
                }
                items.add(
                  _EdgeIndicator(
                    loading: results.loadingNext,
                    label: '↓ Spätere Verbindungen',
                    colors: colors,
                  ),
                );
                return NotificationListener<ScrollNotification>(
                  onNotification: _onScrollNotification,
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    itemCount: items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) => items[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

const _weekdayNames = [
  'Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag',
];

/// Marks a day change while scrolling through earlier/later results
/// (spec 4.2 infinite scroll can cross midnight either direction).
class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.date, required this.colors});

  final DateTime date;
  final AppColors colors;

  String _label() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (date == today) return 'Heute';
    if (date == today.add(const Duration(days: 1))) return 'Morgen';
    if (date == today.subtract(const Duration(days: 1))) return 'Gestern';
    return '${_weekdayNames[date.weekday - 1]}, '
        '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Divider(color: colors.line2, height: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              _label(),
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: colors.text2,
              ),
            ),
          ),
          Expanded(child: Divider(color: colors.line2, height: 1)),
        ],
      ),
    );
  }
}

class _EdgeIndicator extends StatelessWidget {
  const _EdgeIndicator({
    required this.loading,
    required this.label,
    required this.colors,
  });

  final bool loading;
  final String label;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: colors.text3,
            ),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colors.text3,
          ),
        ),
      ),
    );
  }
}
