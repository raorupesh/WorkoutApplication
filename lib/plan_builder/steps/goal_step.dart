import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile_model.dart';
import '../plan_builder_state.dart';

class GoalStep extends StatefulWidget {
  const GoalStep({Key? key}) : super(key: key);

  @override
  State<GoalStep> createState() => _GoalStepState();
}

class _GoalStepState extends State<GoalStep> {
  late final TextEditingController _otherController;

  @override
  void initState() {
    super.initState();
    final state = context.read<PlanBuilderState>();
    _otherController = TextEditingController(text: state.otherGoalDescription);
  }

  @override
  void dispose() {
    _otherController.dispose();
    super.dispose();
  }

  static const _descriptions = {
    FitnessGoal.weightLossMuscleGain:
        'A balanced recomposition plan — build muscle while trimming fat.',
    FitnessGoal.weightGain:
        'Strength-focused training to help you build size and mass.',
    FitnessGoal.fatLoss: 'Higher-rep, cardio-heavy sessions to maximize calorie burn.',
    FitnessGoal.other: 'Tell us what you\'re working toward.',
  };

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PlanBuilderState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What\'s your goal?',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
          ),
          const SizedBox(height: 4),
          Text('We\'ll shape your weekly plan around this.',
              style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          ...FitnessGoal.values.map((g) {
            final selected = state.goal == g;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => state.setGoal(g),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: selected ? Colors.teal.shade50 : Colors.white,
                    border: Border.all(
                      color: selected ? Colors.teal : Colors.grey.shade300,
                      width: selected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selected ? Icons.check_circle : Icons.circle_outlined,
                        color: selected ? Colors.teal : Colors.grey,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(g.label,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 2),
                            Text(_descriptions[g]!,
                                style: TextStyle(
                                    color: Colors.grey.shade600, fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (state.goal == FitnessGoal.other) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _otherController,
              decoration: const InputDecoration(
                labelText: 'Describe your goal',
                border: OutlineInputBorder(),
              ),
              onChanged: state.setOtherGoalDescription,
            ),
          ],
        ],
      ),
    );
  }
}
