import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/user_profile_model.dart';
import '../services/workout_plan_generator.dart';

class GeneratingPlanPage extends StatefulWidget {
  final UserProfile profile;

  const GeneratingPlanPage({Key? key, required this.profile}) : super(key: key);

  @override
  State<GeneratingPlanPage> createState() => _GeneratingPlanPageState();
}

class _GeneratingPlanPageState extends State<GeneratingPlanPage> {
  @override
  void initState() {
    super.initState();
    _generate();
  }

  Future<void> _generate() async {
    final schedule = WorkoutPlanGenerator.generate(widget.profile);
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;
    context.go('/planBuilder/result', extra: schedule);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.teal),
            const SizedBox(height: 24),
            Text(
              'Building your weekly plan...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.teal.shade900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Matching exercises to your goal and schedule',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
