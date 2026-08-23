import '../models/user_profile_model.dart';
import '../models/weekly_schedule_model.dart';

class _ExerciseTemplate {
  final String name;
  final String muscleGroup;
  final String type;

  const _ExerciseTemplate(this.name, this.muscleGroup, this.type);
}

/// Builds a deterministic weekly workout schedule from a [UserProfile].
///
/// Pure local logic for now — no persistence/network — so the generator
/// can be swapped for a server-driven or ML-driven version later without
/// touching the UI layer.
class WorkoutPlanGenerator {
  static const _push = [
    _ExerciseTemplate('Push-ups', 'Chest', 'Reps'),
    _ExerciseTemplate('Bench Press', 'Chest', 'Reps'),
    _ExerciseTemplate('Shoulder Press', 'Shoulders', 'Reps'),
    _ExerciseTemplate('Incline Push-ups', 'Chest', 'Reps'),
    _ExerciseTemplate('Tricep Dips', 'Triceps', 'Reps'),
  ];

  static const _pull = [
    _ExerciseTemplate('Pull-ups', 'Back', 'Reps'),
    _ExerciseTemplate('Bent-over Rows', 'Back', 'Reps'),
    _ExerciseTemplate('Lat Pulldown', 'Back', 'Reps'),
    _ExerciseTemplate('Bicep Curls', 'Biceps', 'Reps'),
    _ExerciseTemplate('Superman Hold', 'Lower Back', 'Seconds'),
  ];

  static const _legs = [
    _ExerciseTemplate('Squats', 'Legs', 'Reps'),
    _ExerciseTemplate('Lunges', 'Legs', 'Reps'),
    _ExerciseTemplate('Glute Bridges', 'Glutes', 'Reps'),
    _ExerciseTemplate('Calf Raises', 'Calves', 'Reps'),
    _ExerciseTemplate('Wall Sit', 'Legs', 'Seconds'),
  ];

  static const _core = [
    _ExerciseTemplate('Plank', 'Core', 'Seconds'),
    _ExerciseTemplate('Russian Twists', 'Core', 'Reps'),
    _ExerciseTemplate('Leg Raises', 'Core', 'Reps'),
    _ExerciseTemplate('Bicycle Crunches', 'Core', 'Reps'),
  ];

  static const _cardio = [
    _ExerciseTemplate('Jumping Jacks', 'Cardio', 'Reps'),
    _ExerciseTemplate('Mountain Climbers', 'Cardio', 'Reps'),
    _ExerciseTemplate('Burpees', 'Cardio', 'Reps'),
    _ExerciseTemplate('Running', 'Cardio', 'Meters'),
    _ExerciseTemplate('Jump Rope', 'Cardio', 'Seconds'),
  ];

  static const _fullBody = [
    _ExerciseTemplate('Squats', 'Legs', 'Reps'),
    _ExerciseTemplate('Push-ups', 'Chest', 'Reps'),
    _ExerciseTemplate('Bent-over Rows', 'Back', 'Reps'),
    _ExerciseTemplate('Lunges', 'Legs', 'Reps'),
    _ExerciseTemplate('Plank', 'Core', 'Seconds'),
    _ExerciseTemplate('Shoulder Press', 'Shoulders', 'Reps'),
  ];

  static WeeklySchedule generate(UserProfile profile) {
    final split = _buildSplit(profile.workoutDays.length);
    final exercisesPerDay = _exerciseCountFor(profile.sessionDurationMinutes);

    final days = <DayPlan>[];
    for (var i = 0; i < profile.workoutDays.length; i++) {
      final dayPref = profile.workoutDays[i];
      final focus = split[i % split.length];
      final templates = _templatesFor(focus, profile.goal, exercisesPerDay);

      days.add(DayPlan(
        day: dayPref.day,
        time: dayPref.time,
        durationMinutes: profile.sessionDurationMinutes,
        focus: focus,
        exercises: templates
            .map((t) => ScheduledExercise(
                  name: t.name,
                  muscleGroup: t.muscleGroup,
                  type: t.type,
                  sets: _setsFor(profile.goal),
                  targetPerSet: _targetFor(t.type, profile.goal),
                ))
            .toList(),
      ));
    }

    return WeeklySchedule(goal: profile.goal, days: days);
  }

  /// Assigns a training split label per day based on how many days/week.
  static List<String> _buildSplit(int daysPerWeek) {
    switch (daysPerWeek) {
      case 0:
      case 1:
        return const ['Full Body'];
      case 2:
        return const ['Full Body', 'Full Body'];
      case 3:
        return const ['Push', 'Pull', 'Legs'];
      case 4:
        return const ['Upper Body', 'Lower Body', 'Upper Body', 'Lower Body'];
      case 5:
        return const ['Push', 'Pull', 'Legs', 'Upper Body', 'Lower Body'];
      case 6:
        return const ['Push', 'Pull', 'Legs', 'Push', 'Pull', 'Legs'];
      default:
        return const [
          'Push',
          'Pull',
          'Legs',
          'Push',
          'Pull',
          'Legs',
          'Active Recovery + Core'
        ];
    }
  }

  static List<_ExerciseTemplate> _templatesFor(
      String focus, FitnessGoal goal, int count) {
    List<_ExerciseTemplate> base;
    switch (focus) {
      case 'Push':
        base = [..._push, ..._core];
        break;
      case 'Pull':
        base = [..._pull, ..._core];
        break;
      case 'Legs':
        base = [..._legs, ..._core];
        break;
      case 'Upper Body':
        base = [..._push, ..._pull];
        break;
      case 'Lower Body':
        base = [..._legs, ..._core];
        break;
      case 'Active Recovery + Core':
        base = [..._core, ..._cardio];
        break;
      default:
        base = [..._fullBody];
    }

    final list = List<_ExerciseTemplate>.from(base);

    // Weave in cardio according to the stated goal.
    if (goal == FitnessGoal.fatLoss) {
      list.addAll(_cardio.take(2));
    } else if (goal == FitnessGoal.weightLossMuscleGain) {
      list.add(_cardio[0]);
    }

    final unique = <String, _ExerciseTemplate>{};
    for (final t in list) {
      unique[t.name] = t;
    }

    final result = unique.values.toList();
    if (result.length > count) return result.sublist(0, count);
    return result;
  }

  static int _exerciseCountFor(int durationMinutes) {
    final estimate = durationMinutes ~/ 10;
    if (estimate < 4) return 4;
    if (estimate > 8) return 8;
    return estimate;
  }

  static int _setsFor(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.weightGain:
        return 4;
      case FitnessGoal.fatLoss:
        return 3;
      case FitnessGoal.weightLossMuscleGain:
        return 3;
      case FitnessGoal.other:
        return 3;
    }
  }

  static int _targetFor(String type, FitnessGoal goal) {
    switch (type) {
      case 'Seconds':
        switch (goal) {
          case FitnessGoal.weightGain:
            return 30;
          case FitnessGoal.fatLoss:
            return 45;
          default:
            return 40;
        }
      case 'Meters':
        switch (goal) {
          case FitnessGoal.fatLoss:
            return 800;
          default:
            return 400;
        }
      case 'Reps':
      default:
        switch (goal) {
          case FitnessGoal.weightGain:
            return 8;
          case FitnessGoal.fatLoss:
            return 18;
          case FitnessGoal.weightLossMuscleGain:
            return 12;
          case FitnessGoal.other:
            return 10;
        }
    }
  }
}
