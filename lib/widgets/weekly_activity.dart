import 'package:flutter/material.dart';

class WeeklyActivityChart extends StatelessWidget {
  final List<double> weeklyCalories;
  final int todayIndex;

  const WeeklyActivityChart({
    super.key,
    required this.weeklyCalories,
    required this.todayIndex,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final hasActivity = weeklyCalories.any((value) => value > 0);

    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Weekly Activity',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            if (!hasActivity)
              const SizedBox(
                height: 150,
                child: Center(
                  child: Text('No activity recorded'),
                ),
              )
            else
              SizedBox(
                height: 150,
                child: CustomPaint(
                  size: const Size(double.infinity, 150),
                  painter: WeeklyChartPainter(
                    values: weeklyCalories,
                    todayIndex: todayIndex,
                    primaryColor: colors.primary,
                    todayColor: colors.primary,
                    inactiveColor: colors.secondaryContainer,
                  ),
                ),
              ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                days.length,
                (index) => Text(
                  days[index],
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: index == todayIndex
                        ? colors.primary
                        : colors.onSurfaceVariant,
                    fontWeight: index == todayIndex
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeeklyChartPainter extends CustomPainter {
  final List<double> values;
  final int todayIndex;
  final Color primaryColor;
  final Color todayColor;
  final Color inactiveColor;

  WeeklyChartPainter({
    required this.values,
    required this.todayIndex,
    required this.primaryColor,
    required this.todayColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length != 7) return;

    final maxValue = values.reduce((a, b) => a > b ? a : b);

    if (maxValue <= 0) return;

    const barWidth = 20.0;
    const gap = 16.0;
    const bottomPadding = 8.0;

    final totalWidth = (barWidth * 7) + (gap * 6);
    final startX = (size.width - totalWidth) / 2;
    final availableHeight = size.height - bottomPadding;

    for (int i = 0; i < values.length; i++) {
      final barHeight =
          (values[i] / maxValue) * availableHeight;

      final left = startX + i * (barWidth + gap);
      final top = availableHeight - barHeight;

      final paint = Paint()
        ..color = i == todayIndex
            ? todayColor
            : inactiveColor;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          left,
          top,
          barWidth,
          barHeight,
        ),
        const Radius.circular(8),
      );

      canvas.drawRRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant WeeklyChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.todayIndex != todayIndex ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.todayColor != todayColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}