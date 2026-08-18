import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/transitous/geocode_match.dart';
import '../../../../core/transitous/location_type.dart';
import '../../application/search_providers.dart';

/// A stop input field with favorites-first, debounced autocomplete
/// (spec 4.1: Von/Bis/Via fields, favorites marked with `*` on top).
class StopSearchField extends ConsumerStatefulWidget {
  const StopSearchField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final GeocodeMatch? value;
  final ValueChanged<GeocodeMatch?> onChanged;

  @override
  ConsumerState<StopSearchField> createState() => _StopSearchFieldState();
}

class _StopSearchFieldState extends ConsumerState<StopSearchField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  final _link = LayerLink();
  final _overlayController = OverlayPortalController();

  Timer? _debounce;
  List<GeocodeMatch> _results = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.value?.name ?? '';
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(covariant StopSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value &&
        widget.value?.name != _controller.text) {
      _controller.text = widget.value?.name ?? '';
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      _overlayController.show();
    } else {
      _overlayController.hide();
    }
  }

  void _onTextChanged(String text) {
    widget.onChanged(null);
    _debounce?.cancel();
    if (text.trim().isEmpty) {
      setState(() {
        _results = [];
        _loading = false;
      });
      return;
    }
    setState(() => _loading = true);
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      final repository = ref.read(stopSearchRepositoryProvider);
      final results = await repository.searchStops(text);
      if (!mounted) return;
      setState(() {
        _results = results;
        _loading = false;
      });
    });
  }

  void _selectStop(GeocodeMatch stop) {
    _controller.text = stop.name;
    widget.onChanged(stop);
    _focusNode.unfocus();
  }

  Future<void> _toggleFavorite(GeocodeMatch stop, bool isFavorite) async {
    final db = ref.read(appDatabaseProvider);
    if (isFavorite) {
      await (db.delete(db.favoriteStops)
            ..where((t) => t.stopId.equals(stop.id)))
          .go();
    } else {
      await db.into(db.favoriteStops).insertOnConflictUpdate(
            FavoriteStopsCompanion.insert(
              stopId: stop.id,
              name: stop.name,
              lat: stop.lat,
              lon: stop.lon,
              createdAt: DateTime.now(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritesAsync = ref.watch(favoriteStopsProvider);
    final favorites = favoritesAsync.value ?? [];
    final favoriteIds = favorites.map((f) => f.stopId).toSet();

    final query = _controller.text.trim();
    final matchingFavorites = query.isEmpty
        ? favorites
        : favorites
            .where((f) => f.name.toLowerCase().contains(query.toLowerCase()))
            .toList();

    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _overlayController,
        overlayChildBuilder: (context) {
          return CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomLeft,
            child: Align(
              alignment: Alignment.topLeft,
              child: _buildDropdown(context, matchingFavorites, favoriteIds),
            ),
          );
        },
        child: TextField(
          controller: _controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            labelText: widget.label,
            border: const OutlineInputBorder(),
            suffixIcon: _loading
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : null,
          ),
          onChanged: _onTextChanged,
        ),
      ),
    );
  }

  Widget _buildDropdown(
    BuildContext context,
    List<FavoriteStop> matchingFavorites,
    Set<String> favoriteIds,
  ) {
    final hasQuery = _controller.text.trim().isNotEmpty;
    if (matchingFavorites.isEmpty && _results.isEmpty) {
      return const SizedBox.shrink();
    }
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(4),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 300),
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: [
            for (final favorite in matchingFavorites)
              ListTile(
                leading: IconButton(
                  icon: const Icon(Icons.star),
                  tooltip: 'Favorit entfernen',
                  onPressed: () => _toggleFavorite(
                    GeocodeMatch(
                      type: LocationType.stop,
                      name: favorite.name,
                      id: favorite.stopId,
                      lat: favorite.lat,
                      lon: favorite.lon,
                      areas: const [],
                      score: 1,
                    ),
                    true,
                  ),
                ),
                title: Text(favorite.name),
                onTap: () => _selectStop(
                  GeocodeMatch(
                    type: LocationType.stop,
                    name: favorite.name,
                    id: favorite.stopId,
                    lat: favorite.lat,
                    lon: favorite.lon,
                    areas: const [],
                    score: 1,
                  ),
                ),
              ),
            if (hasQuery)
              for (final result in _results)
                if (!favoriteIds.contains(result.id))
                  ListTile(
                    leading: IconButton(
                      icon: const Icon(Icons.star_border),
                      tooltip: 'Als Favorit markieren',
                      onPressed: () => _toggleFavorite(result, false),
                    ),
                    title: Text(result.name),
                    subtitle: result.areaLabel != null
                        ? Text(result.areaLabel!)
                        : null,
                    onTap: () => _selectStop(result),
                  ),
          ],
        ),
      ),
    );
  }
}
