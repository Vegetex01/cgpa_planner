import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/analytics/analytics_screen.dart';
import '../features/calculator/application/records.dart';
import '../features/calculator/domain/gpa.dart';
import '../features/calculator/presentation/calculator_screen.dart';
import '../features/calculator/presentation/scale_screen.dart';
import '../features/home/home_screen.dart';
import '../features/planner/planner_screen.dart';

ThemeData theme(Brightness b) => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF14284B), brightness: b));

class CgpaApp extends StatelessWidget {
  const CgpaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CGPA Planner',
        theme: theme(Brightness.light),
        darkTheme: theme(Brightness.dark),
        home: const Shell(),
      );
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: index, children: [
          HomeScreen(onOpenCalculator: () => setState(() => index = 1)),
          const CalculatorScreen(),
          const PlannerScreen(),
          const AnalyticsScreen(),
          const Settings(),
        ]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) => setState(() => index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.calculate_outlined), label: 'Calculator'),
            NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'Planner'),
            NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Analytics'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
          ],
        ),
      );
}

class Upcoming extends StatelessWidget {
  const Upcoming(this.name, this.phase, {super.key});
  final String name;
  final int phase;

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(child: Text('$name is built in phase $phase.')));
}

class Settings extends ConsumerWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(children: [
          ListTile(
            title: const Text('Grading scale'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const ScaleScreen())),
          ),
          ListTile(
          title: const Text('Repeated courses count'),
          trailing: DropdownButton<RepeatPolicy>(
            value: ref.watch(policyProvider),
            onChanged: (v) => ref.read(policyProvider.notifier).state = v!,
            items: const [
              DropdownMenuItem(value: RepeatPolicy.countAll, child: Text('Every attempt')),
              DropdownMenuItem(value: RepeatPolicy.latest, child: Text('Latest only')),
              DropdownMenuItem(value: RepeatPolicy.best, child: Text('Best only')),
            ],
          ),
        ),
        ]),
      );
}
