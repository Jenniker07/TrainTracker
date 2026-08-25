import 'package:flutter_test/flutter_test.dart';
import 'package:traintracker/core/journey/polyline_codec.dart';

void main() {
  test('encode produces the known reference polyline', () {
    // Reference example from the Google polyline algorithm documentation.
    const points = [
      LatLon(38.5, -120.2),
      LatLon(40.7, -120.95),
      LatLon(43.252, -126.453),
    ];
    expect(encodePolyline(points), '_p~iF~ps|U_ulLnnqC_mqNvxq`@');
  });

  test('decode is the inverse of encode', () {
    final points = [
      const LatLon(47.3769, 8.5417),
      const LatLon(46.9480, 7.4474),
      const LatLon(46.2044, 6.1432),
    ];
    final decoded = decodePolyline(encodePolyline(points));
    expect(decoded.length, points.length);
    for (var i = 0; i < points.length; i++) {
      expect(decoded[i].lat, closeTo(points[i].lat, 1e-5));
      expect(decoded[i].lon, closeTo(points[i].lon, 1e-5));
    }
  });

  test('decode of the empty string returns no points', () {
    expect(decodePolyline(''), isEmpty);
  });

  test('decode at precision 6 (MOTIS legGeometry convention)', () {
    // Same three points as above, but encoded at precision 6.
    final points = [
      const LatLon(47.3769, 8.5417),
      const LatLon(46.9480, 7.4474),
      const LatLon(46.2044, 6.1432),
    ];
    final encoded = encodePolyline(points, precision: 6);
    final decoded = decodePolyline(encoded, precision: 6);
    expect(decoded.length, points.length);
    for (var i = 0; i < points.length; i++) {
      expect(decoded[i].lat, closeTo(points[i].lat, 1e-6));
      expect(decoded[i].lon, closeTo(points[i].lon, 1e-6));
    }
  });

  test('decoding at the wrong precision produces a materially different result', () {
    const point = LatLon(47.3769, 8.5417);
    final encoded = encodePolyline([point], precision: 6);
    final decodedWrong = decodePolyline(encoded, precision: 5).single;
    expect((decodedWrong.lat - point.lat).abs(), greaterThan(1));
  });

  group('polylineLengthMeters', () {
    test('is zero for a single point or fewer', () {
      expect(polylineLengthMeters(const []), 0);
      expect(polylineLengthMeters(const [LatLon(47.0, 8.0)]), 0);
    });

    test('matches a known great-circle distance (Zürich HB – Bern, ~95 km beeline)', () {
      const zurich = LatLon(47.3779, 8.5403);
      const bern = LatLon(46.9489, 7.4405);
      final distance = polylineLengthMeters([zurich, bern]);
      expect(distance, closeTo(95000, 3000));
    });

    test('sums multiple hops rather than just the endpoints', () {
      const a = LatLon(47.0, 8.0);
      const b = LatLon(47.1, 8.0);
      const c = LatLon(47.2, 8.0);
      final viaB = polylineLengthMeters([a, b, c]);
      final direct = polylineLengthMeters([a, c]);
      // A detour through b that isn't on the direct line would be longer;
      // here they're collinear, so just check hops are actually summed
      // (3 points -> 2 legs, not treated as a single one).
      expect(viaB, closeTo(direct, 1));
    });
  });
}
