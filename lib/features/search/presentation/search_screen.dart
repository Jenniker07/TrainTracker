import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../application/search_form_controller.dart';
import 'widgets/stop_search_field.dart';
import 'widgets/time_selector.dart';
import 'widgets/traffic_category_filter_chips.dart';
import 'widgets/transfer_speed_selector.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(searchFormProvider);
    final formController = ref.read(searchFormProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Suche')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      StopSearchField(
                        label: 'Von',
                        value: formState.from,
                        onChanged: formController.setFrom,
                      ),
                      const SizedBox(height: 8),
                      StopSearchField(
                        label: 'Bis',
                        value: formState.to,
                        onChanged: formController.setTo,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.swap_vert),
                  tooltip: 'Von/Bis tauschen',
                  onPressed: formController.swapFromTo,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (formState.viaExpanded)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: StopSearchField(
                  label: 'Via',
                  value: formState.via,
                  onChanged: formController.setVia,
                ),
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: formController.toggleViaExpanded,
                  icon: const Icon(Icons.add),
                  label: const Text('Via'),
                ),
              ),
            const SizedBox(height: 16),
            TimeSelector(
              timeMode: formState.timeMode,
              dateTime: formState.dateTime,
              onTimeModeChanged: formController.setTimeMode,
              onDateTimeChanged: formController.setDateTime,
              onNow: formController.setNow,
            ),
            const SizedBox(height: 16),
            TrafficCategoryFilterChips(
              selected: formState.selectedCategories,
              onToggle: formController.toggleCategory,
            ),
            const SizedBox(height: 16),
            TransferSpeedSelector(
              value: formState.transferSpeed,
              onChanged: formController.setTransferSpeed,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: formState.from != null && formState.to != null
                  ? () {
                      formController.submitSearch();
                      context.push('/search/results');
                    }
                  : null,
              child: const Text('Suchen'),
            ),
          ],
        ),
      ),
    );
  }
}
