import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile_model.dart';
import '../plan_builder_state.dart';

class BodyInfoStep extends StatefulWidget {
  const BodyInfoStep({Key? key}) : super(key: key);

  @override
  State<BodyInfoStep> createState() => _BodyInfoStepState();
}

class _BodyInfoStepState extends State<BodyInfoStep> {
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  late final TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    final state = context.read<PlanBuilderState>();
    _weightController =
        TextEditingController(text: state.weight?.toString() ?? '');
    _heightController =
        TextEditingController(text: state.height?.toString() ?? '');
    _ageController = TextEditingController(text: state.age?.toString() ?? '');
  }

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _ageController.dispose();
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
            'Tell us about yourself',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
          ),
          const SizedBox(height: 4),
          Text('This helps us tailor your weekly plan.',
              style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          _buildLabeledField(
            label: 'Weight',
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      hintText: 'e.g. 70',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) =>
                        state.setWeight(double.tryParse(v)),
                  ),
                ),
                const SizedBox(width: 12),
                _buildUnitToggle<WeightUnit>(
                  options: const {WeightUnit.kg: 'kg', WeightUnit.lb: 'lb'},
                  selected: state.weightUnit,
                  onSelected: state.setWeightUnit,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildLabeledField(
            label: 'Height',
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _heightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText:
                          state.heightUnit == HeightUnit.cm ? 'e.g. 175' : 'e.g. 5.9',
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (v) =>
                        state.setHeight(double.tryParse(v)),
                  ),
                ),
                const SizedBox(width: 12),
                _buildUnitToggle<HeightUnit>(
                  options: const {HeightUnit.cm: 'cm', HeightUnit.ft: 'ft'},
                  selected: state.heightUnit,
                  onSelected: state.setHeightUnit,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildLabeledField(
            label: 'Age',
            child: TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'e.g. 28',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => state.setAge(int.tryParse(v)),
            ),
          ),
          const SizedBox(height: 20),
          _buildLabeledField(
            label: 'Gender',
            child: Wrap(
              spacing: 10,
              children: Gender.values.map((g) {
                final label = g == Gender.male
                    ? 'Male'
                    : g == Gender.female
                        ? 'Female'
                        : 'Other';
                return ChoiceChip(
                  label: Text(label),
                  selected: state.gender == g,
                  selectedColor: Colors.teal.shade200,
                  onSelected: (_) => state.setGender(g),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  Widget _buildUnitToggle<T>({
    required Map<T, String> options,
    required T selected,
    required ValueChanged<T> onSelected,
  }) {
    return ToggleButtons(
      isSelected: options.keys.map((k) => k == selected).toList(),
      onPressed: (index) => onSelected(options.keys.elementAt(index)),
      borderRadius: BorderRadius.circular(8),
      selectedColor: Colors.white,
      fillColor: Colors.teal,
      color: Colors.teal,
      constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
      children: options.values.map((v) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(v),
      )).toList(),
    );
  }
}
