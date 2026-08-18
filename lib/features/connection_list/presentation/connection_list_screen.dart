import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(planResultsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Verbindungen')),
      body: resultsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Fehler bei der Verbindungssuche: $error'),
          ),
        ),
        data: (results) {
          if (results.itineraries.isEmpty) {
            return const Center(child: Text('Keine Verbindungen gefunden.'));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: _onScrollNotification,
            child: ListView.separated(
              controller: _scrollController,
              itemCount: results.itineraries.length + 2,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _EdgeIndicator(loading: results.loadingPrevious);
                }
                if (index == results.itineraries.length + 1) {
                  return _EdgeIndicator(loading: results.loadingNext);
                }
                final itinerary = results.itineraries[index - 1];
                return ConnectionRow(
                  itinerary: itinerary,
                  onTap: () {
                    ref
                        .read(selectedItineraryProvider.notifier)
                        .select(itinerary);
                    context.push(
                      '/search/results/detail/'
                      '${Uri.encodeComponent(itinerary.id)}',
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _EdgeIndicator extends StatelessWidget {
  const _EdgeIndicator({required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (!loading) return const SizedBox(height: 24);
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}
