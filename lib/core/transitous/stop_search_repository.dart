import 'geocode_match.dart';
import 'location_type.dart';
import 'transitous_client.dart';

/// Resolves user-typed text to stops via the MOTIS `/api/v1/geocode`
/// endpoint, restricted to `STOP` results (spec 4.1: "Nur Haltestellen,
/// keine Relationen").
class StopSearchRepository {
  StopSearchRepository(this._client);

  final TransitousClient _client;

  Future<List<GeocodeMatch>> searchStops(String text) async {
    if (text.trim().isEmpty) return [];

    final response = await _client.dio.get<List<dynamic>>(
      '/v1/geocode',
      queryParameters: {
        'text': text,
        'type': [LocationType.stop.toJson()],
      },
    );

    final results = response.data ?? [];
    return results
        .map((e) => GeocodeMatch.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
