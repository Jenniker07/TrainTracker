import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/app_colors.dart';
import '../application/search_form_controller.dart';
import '../application/search_providers.dart';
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
    final colors = context.colors;
    final favorites = ref.watch(favoriteStopsProvider).value ?? [];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 6, 0, 0),
                child: Text(
                  'Suche',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.4,
                    color: colors.text,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        border: Border.all(color: colors.line2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          StopSearchField(
                            hint: 'Von',
                            leading: _DotIcon(color: colors.text),
                            value: formState.from,
                            onChanged: formController.setFrom,
                          ),
                          if (formState.viaExpanded)
                            StopSearchField(
                              hint: 'Via',
                              leading: Text(
                                '+',
                                style: TextStyle(
                                  color: colors.text3,
                                  fontSize: 13,
                                ),
                              ),
                              value: formState.via,
                              onChanged: formController.setVia,
                              showTopBorder: true,
                            ),
                          StopSearchField(
                            hint: 'Bis',
                            leading: _SquareIcon(color: colors.text),
                            value: formState.to,
                            onChanged: formController.setTo,
                            showTopBorder: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _SwapButton(
                    colors: colors,
                    onTap: formController.swapFromTo,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  InkWell(
                    onTap: formController.toggleViaExpanded,
                    borderRadius: BorderRadius.circular(9),
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: colors.line, style: BorderStyle.solid),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(
                        formState.viaExpanded ? '– Via entfernen' : '+ Via',
                        style: TextStyle(fontSize: 12.5, color: colors.text2),
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (favorites.isNotEmpty)
                    Text(
                      'Favoriten',
                      style: TextStyle(fontSize: 12, color: colors.text3),
                    ),
                ],
              ),
              if (favorites.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final favorite in favorites)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          border: Border.all(color: colors.line2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              '★',
                              style: TextStyle(
                                color: Color(0xFFC98A00),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              favorite.name,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: colors.text,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              TimeSelector(
                timeMode: formState.timeMode,
                dateTime: formState.dateTime,
                onTimeModeChanged: formController.setTimeMode,
                onDateTimeChanged: formController.setDateTime,
                onNow: formController.setNow,
              ),
              const SizedBox(height: 18),
              Text(
                'VERKEHRSART',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: colors.text3,
                ),
              ),
              const SizedBox(height: 9),
              TrafficCategoryFilterChips(
                selected: formState.selectedCategories,
                onToggle: formController.toggleCategory,
              ),
              const SizedBox(height: 18),
              Text(
                'UMSTEIGE-TEMPO',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                  color: colors.text3,
                ),
              ),
              const SizedBox(height: 9),
              TransferSpeedSelector(
                value: formState.transferSpeed,
                onChanged: formController.setTransferSpeed,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.text,
                    foregroundColor: colors.onFern,
                    padding: const EdgeInsets.symmetric(vertical: 17),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onPressed: formState.from != null && formState.to != null
                      ? () {
                          formController.submitSearch();
                          context.push('/search/results');
                        }
                      : null,
                  child: const Text('Verbindungen suchen'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DotIcon extends StatelessWidget {
  const _DotIcon({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2.5),
      ),
    );
  }
}

class _SquareIcon extends StatelessWidget {
  const _SquareIcon({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(1.5),
      ),
    );
  }
}

class _SwapButton extends StatelessWidget {
  const _SwapButton({required this.colors, required this.onTap});
  final AppColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.surface2,
          border: Border.all(color: colors.line),
        ),
        child: Icon(Icons.swap_vert, size: 18, color: colors.text),
      ),
    );
  }
}
