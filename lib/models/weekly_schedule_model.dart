import 'user_profile_model.dart';

class ScheduledExercise {
  final String name;
  final String muscleGroup;
  final String type; // 'Reps', 'Seconds', or 'Meters'
  final int sets;
  final int targetPerSet;

  const ScheduledExercise({
    required this.name,
    required this.muscleGroup,
    required this.type,
    required this.sets,
    required this.targetPerSet,
  });
}

class DayPlan {
  final String day;
  final PlanTime time;
  final int durationMinutes;
  final String focus;
  final List<ScheduledExercise> exercises;

  const DayPlan({
    required this.day,
    required this.time,
    required this.durationMinutes,
    required this.focus,
    required this.exercises,
  });
}

class WeeklySchedule {
  final FitnessGoal goal;
  final List<DayPlan> days;

  const WeeklySchedule({required this.goal, required this.days});
}
