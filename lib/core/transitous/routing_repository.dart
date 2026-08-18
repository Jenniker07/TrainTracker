import 'mode.dart';
import 'plan_response.dart';
import 'transitous_client.dart';

/// Computes connections via the MOTIS `/api/v6/plan` endpoint
/// (spec 4.2 data source).
class RoutingRepository {
  RoutingRepository(this._client);

  final TransitousClient _client;

  Future<PlanResponse> plan({
    required String fromPlace,
    required String toPlace,
    String? viaPlace,
    required DateTime time,
    required bool arriveBy,
    List<Mode>? transitModes,
    required Duration additionalTransferTime,
    String? pageCursor,
  }) async {
    final response = await _client.dio.get<Map<String, dynamic>>(
      '/v6/plan',
      queryParameters: {
        'fromPlace': fromPlace,
        'toPlace': toPlace,
        if (viaPlace != null) 'via': [viaPlace],
        'time': _toMillisecondIso8601(time),
        'arriveBy': arriveBy,
        if (transitModes != null && transitModes.isNotEmpty)
          'transitModes': transitModes.map((m) => m.apiName).toList(),
        'additionalTransferTime': additionalTransferTime.inMinutes,
        'pageCursor': ?pageCursor,
      },
    );

    return PlanResponse.fromJson(response.data!);
  }
}

/// `DateTime.toIso8601String()` emits microsecond precision (6 fractional
/// digits) whenever `DateTime.now()` has a nonzero microsecond component.
/// The MOTIS `time` parameter silently misparses that: instead of
/// rejecting it, it falls back to an unrelated (and wrong) date. Truncating
/// to millisecond precision avoids this.
String _toMillisecondIso8601(DateTime time) {
  final utc = time.toUtc();
  final truncated = DateTime.utc(
    utc.year,
    utc.month,
    utc.day,
    utc.hour,
    utc.minute,
    utc.second,
    utc.millisecond,
  );
  return truncated.toIso8601String();
}
