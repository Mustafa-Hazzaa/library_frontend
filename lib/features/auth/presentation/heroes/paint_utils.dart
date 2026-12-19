import 'dart:math' as math;
import 'dart:ui';

double deg(double degrees) => degrees * math.pi / 180;

/// Draws [path] as a dashed line (Flutter has no built-in dashed stroke).
void drawDashed(Canvas canvas, Path path, Paint paint,
    {double dash = 4, double gap = 9}) {
  for (final metric in path.computeMetrics()) {
    var distance = 0.0;
    while (distance < metric.length) {
      final end = math.min(distance + dash, metric.length);
      canvas.drawPath(metric.extractPath(distance, end), paint);
      distance += dash + gap;
    }
  }
}
