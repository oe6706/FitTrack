import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';

class WeightChart extends StatelessWidget {
  final List<double> weights;
  final List<DateTime> dates;

  const WeightChart({super.key, required this.weights, required this.dates});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'تطور وزنك 📈',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'تابع التغير في وزنك مع الوقت',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            width: double.infinity,
            child: CustomPaint(painter: WeightChartPainter(weights, dates)),
          ),
        ],
      ),
    );
  }
}

class WeightChartPainter extends CustomPainter {
  final List<double> weights;
  final List<DateTime> dates;

  WeightChartPainter(this.weights, this.dates);

  @override
  void paint(Canvas canvas, Size size) {
    if (weights.isEmpty) return;

    const bottomSpace = 25.0;
    final chartHeight = size.height - bottomSpace;

    final gridPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1;

    final linePaint = Paint()
      ..color = orange
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final pointPaint = Paint()
      ..color = orange
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 4; i++) {
      final y = i * chartHeight / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final textStyle = const TextStyle(color: Colors.white70, fontSize: 11);

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    double minWeight = weights.reduce((a, b) => a < b ? a : b);
    double maxWeight = weights.reduce((a, b) => a > b ? a : b);

    if (minWeight == maxWeight) {
      minWeight -= 1;
      maxWeight += 1;
    }

    final path = Path();

    for (int i = 0; i < weights.length; i++) {
      final x = weights.length == 1
          ? size.width / 2
          : i * size.width / (weights.length - 1);

      final y =
          chartHeight -
          ((weights[i] - minWeight) / (maxWeight - minWeight)) * chartHeight;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, linePaint);

    for (int i = 0; i < weights.length; i++) {
      final x = weights.length == 1
          ? size.width / 2
          : i * size.width / (weights.length - 1);

      final y =
          chartHeight -
          ((weights[i] - minWeight) / (maxWeight - minWeight)) * chartHeight;

      canvas.drawCircle(Offset(x, y), 5, pointPaint);

      if (i < dates.length) {
        final dateText = '${dates[i].day}/${dates[i].month}';

        textPainter.text = TextSpan(text: dateText, style: textStyle);

        textPainter.layout();

        final textX = (x - textPainter.width / 2).clamp(
          0.0,
          size.width - textPainter.width,
        );

        textPainter.paint(canvas, Offset(textX, chartHeight + 5));
      }
    }
  }

  @override
  bool shouldRepaint(covariant WeightChartPainter oldDelegate) {
    return oldDelegate.weights != weights || oldDelegate.dates != dates;
  }
}
