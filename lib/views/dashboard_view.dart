import 'package:fit_life_mini_new/controllers/navigation_controller.dart';
import 'package:fit_life_mini_new/widgets/recent_workout_card.dart';
import 'package:fit_life_mini_new/widgets/stat_card.dart';
import 'package:fit_life_mini_new/widgets/weekly_activity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});
  final now = DateTime.now();

  String getGreeting() {
    if (now.hour < 12) {
      return 'Good Morning';
    } else if (now.hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  String getFormattedDate() {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              getGreeting(),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              getFormattedDate(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),

            Row(
              children: const [
                Expanded(
                  child: StatCard(
                    title: "Today's Calories Burned",
                    value: '0',
                    unit: 'kcal',
                    icon: Icons.local_fire_department_rounded,
                  ),
                ),

                SizedBox(width: 16),

                Expanded(
                  child: StatCard(
                    title: 'Workouts Completed',
                    value: '0',
                    unit: 'workouts',
                    icon: Icons.fitness_center_rounded,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            WeeklyActivityChart(
              weeklyCalories: const [10, 5, 11, 13, 8, 2, 9],
              todayIndex: DateTime.now().weekday - 1,
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Workouts',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Get.find<NavigationController>().changeTab(1);
                  },
                  child: const Text('View All'),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const RecentWorkoutCard(
              title: 'Morning Run',
              type: 'Cardio',
              duration: '30',
              calories: '250',
              date: 'Today',
            ),

            const RecentWorkoutCard(
              title: 'Weight Training',
              type: 'Strength',
              duration: '45',
              calories: '320',
              date: 'Yesterday',
            ),

            const RecentWorkoutCard(
              title: 'Yoga Session',
              type: 'Yoga',
              duration: '20',
              calories: '100',
              date: 'Yesterday',
            ),
          ],
        ),
      ),
    );
  }
}
