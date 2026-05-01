part of 'extension.dart';

extension WaveformCanvasExtension on Canvas {
  void drawAnimatedWaveform({
    required Animation<double> animation,
    required Size size,
  }) {
    final centerY = size.height * 0.35;
    final waveWidth = size.width;
    const waveAmplitude = 15.0;
    const waveFreq = 0.02;
    final progress = (animation.value * 2) % 1.0;
    final startX = -waveWidth;

    final primaryPaint = Paint()
      ..color = const Color(0xFF6366f1).withValues(alpha: 0.08)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    drawWavePath(
      startX: startX,
      centerY: centerY,
      waveWidth: waveWidth,
      waveAmplitude: waveAmplitude,
      waveFreq: waveFreq,
      progress: progress,
      phaseShift: 0,
      amplitudeScale: 1,
      paint: primaryPaint,
    );

    final secondaryPaint = Paint()
      ..color = const Color(0xFF8b5cf6).withValues(alpha: 0.05)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    drawWavePath(
      startX: startX,
      centerY: centerY,
      waveWidth: waveWidth,
      waveAmplitude: waveAmplitude,
      waveFreq: waveFreq,
      progress: progress,
      phaseShift: 1.57,
      amplitudeScale: 0.6,
      paint: secondaryPaint,
    );
  }

  void drawWavePath({
    required double startX,
    required double centerY,
    required double waveWidth,
    required double waveAmplitude,
    required double waveFreq,
    required double progress,
    required double phaseShift,
    required double amplitudeScale,
    required Paint paint,
  }) {
    final path = Path()..moveTo(startX, centerY);

    for (var x = startX; x < waveWidth * 2; x += 2) {
      final xOffset = (x + progress * waveWidth) % (waveWidth * 2);
      final y =
          centerY +
          waveAmplitude *
              amplitudeScale *
              Math.sin(xOffset * waveFreq + progress * 6.28 + phaseShift);
      path.lineTo(xOffset, y);
    }

    drawPath(path, paint);
  }
}
