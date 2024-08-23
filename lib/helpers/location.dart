import 'dart:math';

double distanceBetweenInKm(double d, double e, double lat, double long) {
  const int earthRadius = 6371; // in kilometers
  double dLat = _toRadians(lat - d);
  double dLong = _toRadians(long - e);
  double a = pow(sin(dLat / 2), 2) +
      cos(_toRadians(d)) * cos(_toRadians(lat)) * pow(sin(dLong / 2), 2);
  double c = 2 * atan2(sqrt(a), sqrt(1 - a));
  double distance = earthRadius * c;
  return distance;
}

double _toRadians(double degree) {
  return degree * pi / 180;
}
