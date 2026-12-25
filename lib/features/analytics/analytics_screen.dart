import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../calculator/application/records.dart';
import '../calculator/domain/gpa.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final semesters = ref.watch(recordsProvider);
    final scale = ref.watch(scaleProvider);
    final policy = ref.watch(policyProvider);
    final colors = Theme.of(context).colorScheme;

    final gpas = <double>[], cgpas = <double>[];
    for (final (i, s) in semesters.indexed) {
      final g = gpa(s.courses, scale);
      if (g == null) continue;
      gpas.add(g);
      cgpas.add(cgpa(semesters.sublist(0, i + 1), policy: policy, scale: scale)!);
    }
    final counts = [
      for (final band in scale)
        semesters
            .expand((s) => s.courses)
            .where((c) => c.grade(scale)?.letter == band.letter)
            .length,
    ];

    LineChartBarData series(List<double> values, Color color) => LineChartBarData(
          spots: [for (final (i, v) in values.indexed) FlSpot(i + 1, v)],
          color: color,
          barWidth: 3,
        );

    const hidden = AxisTitles(sideTitles: SideTitles(showTitles: false));

    Widget line(String label, double value) =>
        ListTile(title: Text(label), trailing: Text(value.toStringAsFixed(2)));

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: gpas.isEmpty
          ? const Center(child: Text('Add graded courses to see your charts.'))
          : ListView(padding: const EdgeInsets.all(16), children: [
              line('Current CGPA', cgpas.last),
              line('Highest semester GPA', gpas.reduce(max)),
              line('Lowest semester GPA', gpas.reduce(min)),
              const Text('GPA (solid colour) and CGPA (accent) by semester'),
              const SizedBox(height: 16),
              SizedBox(
                height: 220,
                child: LineChart(LineChartData(
                  minX: 1,
                  maxX: max(gpas.length, 2).toDouble(),
                  minY: 0,
                  maxY: scale.first.points,
                  lineBarsData: [series(gpas, colors.primary), series(cgpas, colors.tertiary)],
                  titlesData: const FlTitlesData(
                    topTitles: hidden,
                    rightTitles: hidden,
                    bottomTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true, interval: 1, reservedSize: 28)),
                  ),
                )),
              ),
              const SizedBox(height: 24),
              const Text('Grade distribution'),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: BarChart(BarChartData(
                  barGroups: [
                    for (final (i, n) in counts.indexed)
                      BarChartGroupData(x: i, barRods: [
                        BarChartRodData(toY: n.toDouble(), color: colors.primary, width: 20),
                      ]),
                  ],
                  titlesData: FlTitlesData(
                    topTitles: hidden,
                    rightTitles: hidden,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (x, meta) => Text(scale[x.toInt()].letter),
                      ),
                    ),
                  ),
                )),
              ),
            ]),
    );
  }
}
