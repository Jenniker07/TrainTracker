import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final controller = ref.read(planResultsProvider.notifier);

    if (position.pixels >= position.maxScrollExtent - 200) {
      controller.loadNext();
    }
    if (position.pixels <= 200) {
      final oldExtent = position.maxScrollExtent;
      controller.loadPrevious().then((_) {
        if (!_scrollController.hasClients) return;
        final newExtent = _scrollController.position.maxScrollExtent;
        final delta = newExtent - oldExtent;
        if (delta > 0) {
          _scrollController.jumpTo(_scrollController.position.pixels + delta);
        }
      });
    }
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
          return ListView.separated(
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
                onTap: () {},
              );
            },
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
