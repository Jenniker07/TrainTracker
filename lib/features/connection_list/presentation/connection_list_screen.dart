import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_colors.dart';
import '../../../core/transfer_speed.dart';
import '../../search/application/search_form_controller.dart';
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

  String _formatQueryTime(DateTime? dateTime) {
    if (dateTime == null) {
      final now = DateTime.now();
      return 'Heute, ab ${now.hour.toString().padLeft(2, '0')}:'
          '${now.minute.toString().padLeft(2, '0')}';
    }
    return 'Heute, ab ${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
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
                      _formatQueryTime(formState.dateTime),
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
                return NotificationListener<ScrollNotification>(
                  onNotification: _onScrollNotification,
                  child: ListView.separated(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    itemCount: results.itineraries.length + 2,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _EdgeIndicator(
                          loading: results.loadingPrevious,
                          label: '↑ Frühere Verbindungen',
                          colors: colors,
                        );
                      }
                      if (index == results.itineraries.length + 1) {
                        return _EdgeIndicator(
                          loading: results.loadingNext,
                          label: '↓ Spätere Verbindungen',
                          colors: colors,
                        );
                      }
                      final itinerary = results.itineraries[index - 1];
                      return ConnectionRow(itinerary: itinerary);
                    },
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
