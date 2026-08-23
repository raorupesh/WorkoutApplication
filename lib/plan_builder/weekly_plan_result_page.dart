import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/user_profile_model.dart';
import '../models/weekly_schedule_model.dart';

class WeeklyPlanResultPage extends StatelessWidget {
  final WeeklySchedule schedule;

  const WeeklyPlanResultPage({Key? key, required this.schedule}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Weekly Plan'),
        backgroundColor: Colors.teal,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.teal.shade50,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.flag, color: Colors.teal),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Goal: ${schedule.goal.label}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 15),
                  ),
                ),
                Text('${schedule.days.length} days/week',
                    style: TextStyle(color: Colors.teal.shade700)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: schedule.days.length,
              itemBuilder: (context, index) {
                final day = schedule.days[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ExpansionTile(
                    initiallyExpanded: index == 0,
                    title: Text(day.day,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(
                        '${day.focus} · ${day.time.format()} · ${day.durationMinutes} min'),
                    childrenPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    children: day.exercises.map((e) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                  color: Colors.teal, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e.name,
                                      style:
                                          const TextStyle(fontWeight: FontWeight.w600)),
                                  Text(e.muscleGroup,
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.grey.shade600)),
                                ],
                              ),
                            ),
                            Text(
                              '${e.sets} x ${e.targetPerSet}${_unitSuffix(e.type)}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.teal),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go('/workoutPlanSelection'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Done', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _unitSuffix(String type) {
    switch (type) {
      case 'Seconds':
        return 's';
      case 'Meters':
        return 'm';
      default:
        return ' reps';
    }
  }
}
