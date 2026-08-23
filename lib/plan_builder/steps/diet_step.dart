import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile_model.dart';
import '../plan_builder_state.dart';

class DietStep extends StatefulWidget {
  const DietStep({Key? key}) : super(key: key);

  @override
  State<DietStep> createState() => _DietStepState();
}

class _DietStepState extends State<DietStep> {
  late final TextEditingController _customAllergyController;

  @override
  void initState() {
    super.initState();
    final state = context.read<PlanBuilderState>();
    _customAllergyController = TextEditingController(text: state.customAllergy);
  }

  @override
  void dispose() {
    _customAllergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PlanBuilderState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Diet preferences',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
          ),
          const SizedBox(height: 4),
          Text('We\'ll use this later for nutrition guidance.',
              style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          const Text('Food type', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: FoodPreference.values.map((f) {
              return ChoiceChip(
                label: Text(f.label),
                selected: state.foodPreference == f,
                selectedColor: Colors.teal.shade200,
                onSelected: (_) => state.setFoodPreference(f),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Allergies', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: kCommonAllergies.map((a) {
              return FilterChip(
                label: Text(a),
                selected: state.allergies.contains(a),
                selectedColor: Colors.teal.shade200,
                onSelected: (_) => state.toggleAllergy(a),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _customAllergyController,
            decoration: const InputDecoration(
              labelText: 'Other allergies (optional)',
              hintText: 'e.g. Peanuts, Sesame',
              border: OutlineInputBorder(),
            ),
            onChanged: state.setCustomAllergy,
          ),
        ],
      ),
    );
  }
}
