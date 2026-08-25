import 'dart:math' as math;

/// A decoded point of a Google-encoded polyline.
class LatLon {
  const LatLon(this.lat, this.lon);

  final double lat;
  final double lon;
}

const _earthRadiusMeters = 6371000.0;

/// Sums the great-circle distance between consecutive [points]. Used to
/// derive a leg's real distance (spec 4.6: "aus der gematchten
/// Geometrie, nicht Luftlinie") from MOTIS's `legGeometry`, which
/// already follows the actual rail/road path — summing many short
/// great-circle hops along that path is not the same shortcut as one
/// straight line between the endpoints.
double polylineLengthMeters(List<LatLon> points) {
  var total = 0.0;
  for (var i = 0; i < points.length - 1; i++) {
    total += _haversineMeters(points[i], points[i + 1]);
  }
  return total;
}

double _haversineMeters(LatLon a, LatLon b) {
  final lat1 = a.lat * math.pi / 180;
  final lat2 = b.lat * math.pi / 180;
  final dLat = (b.lat - a.lat) * math.pi / 180;
  final dLon = (b.lon - a.lon) * math.pi / 180;
  final h = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(lat1) * math.cos(lat2) * math.sin(dLon / 2) * math.sin(dLon / 2);
  final c = 2 * math.atan2(math.sqrt(h), math.sqrt(1 - h));
  return _earthRadiusMeters * c;
}

/// Encodes [points] using the Google polyline algorithm. [precision]
/// controls the number of decimal digits preserved (`10^precision`) —
/// this codebase always stores polylines at the standard precision 5;
/// higher precisions (MOTIS's `legGeometry` uses 6) are only decoded on
/// the way in, never encoded.
String encodePolyline(List<LatLon> points, {int precision = 5}) {
  final factor = _factorFor(precision);
  final buffer = StringBuffer();
  var previousLat = 0;
  var previousLon = 0;
  for (final point in points) {
    final lat = (point.lat * factor).round();
    final lon = (point.lon * factor).round();
    _encodeValue(lat - previousLat, buffer);
    _encodeValue(lon - previousLon, buffer);
    previousLat = lat;
    previousLon = lon;
  }
  return buffer.toString();
}

/// Decodes a Google-encoded polyline produced by [encodePolyline] (or by
/// MOTIS, which encodes `legGeometry.points` at [precision] 6 —
/// see `Leg.legGeometryPoints`).
List<LatLon> decodePolyline(String encoded, {int precision = 5}) {
  final factor = _factorFor(precision);
  final points = <LatLon>[];
  var index = 0;
  var lat = 0;
  var lon = 0;
  while (index < encoded.length) {
    lat += _decodeValue(encoded, () => index, (next) => index = next);
    lon += _decodeValue(encoded, () => index, (next) => index = next);
    points.add(LatLon(lat / factor, lon / factor));
  }
  return points;
}

double _factorFor(int precision) {
  var factor = 1.0;
  for (var i = 0; i < precision; i++) {
    factor *= 10;
  }
  return factor;
}

void _encodeValue(int value, StringBuffer buffer) {
  var v = value < 0 ? ~(value << 1) : (value << 1);
  while (v >= 0x20) {
    buffer.writeCharCode((0x20 | (v & 0x1f)) + 63);
    v >>= 5;
  }
  buffer.writeCharCode(v + 63);
}

int _decodeValue(String encoded, int Function() getIndex, void Function(int) setIndex) {
  var result = 0;
  var shift = 0;
  var index = getIndex();
  int b;
  do {
    b = encoded.codeUnitAt(index++) - 63;
    result |= (b & 0x1f) << shift;
    shift += 5;
  } while (b >= 0x20);
  setIndex(index);
  return (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
}
