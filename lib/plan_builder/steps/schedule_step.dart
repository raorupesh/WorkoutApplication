import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile_model.dart';
import '../plan_builder_state.dart';

class ScheduleStep extends StatelessWidget {
  const ScheduleStep({Key? key}) : super(key: key);

  static const _durations = [30, 45, 60, 90];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PlanBuilderState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'When can you train?',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal.shade900),
          ),
          const SizedBox(height: 4),
          Text('Pick your workout days and a time for each.',
              style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 24),
          ...kWeekdays.map((day) {
            final selected = state.dayTimes.containsKey(day);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: selected ? Colors.teal.shade50 : Colors.white,
                  border: Border.all(
                      color: selected ? Colors.teal : Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: selected,
                      activeColor: Colors.teal,
                      onChanged: (_) => state.toggleDay(day),
                    ),
                    Expanded(
                      child: Text(day,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 15)),
                    ),
                    if (selected)
                      TextButton.icon(
                        icon: const Icon(Icons.access_time, size: 18),
                        label: Text(state.dayTimes[day]!.format()),
                        onPressed: () async {
                          final current = state.dayTimes[day]!;
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay(
                                hour: current.hour, minute: current.minute),
                          );
                          if (picked != null) {
                            state.setTimeForDay(
                              day,
                              PlanTime(hour: picked.hour, minute: picked.minute),
                            );
                          }
                        },
                      ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          const Text('Session length',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            children: _durations.map((d) {
              return ChoiceChip(
                label: Text('$d min'),
                selected: state.sessionDurationMinutes == d,
                selectedColor: Colors.teal.shade200,
                onSelected: (_) => state.setSessionDuration(d),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
