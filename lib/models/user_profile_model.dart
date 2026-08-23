enum WeightUnit { kg, lb }

enum HeightUnit { cm, ft }

enum Gender { male, female, other }

enum FoodPreference { vegetarian, nonVegetarian, vegan, eggetarian }

enum FitnessGoal { weightLossMuscleGain, weightGain, fatLoss, other }

extension FoodPreferenceLabel on FoodPreference {
  String get label {
    switch (this) {
      case FoodPreference.vegetarian:
        return 'Vegetarian';
      case FoodPreference.nonVegetarian:
        return 'Non-Vegetarian';
      case FoodPreference.vegan:
        return 'Vegan';
      case FoodPreference.eggetarian:
        return 'Eggetarian';
    }
  }
}

extension FitnessGoalLabel on FitnessGoal {
  String get label {
    switch (this) {
      case FitnessGoal.weightLossMuscleGain:
        return 'Weight Loss and Muscle Gain';
      case FitnessGoal.weightGain:
        return 'Weight Gain';
      case FitnessGoal.fatLoss:
        return 'Fat Loss Purely';
      case FitnessGoal.other:
        return 'Other';
    }
  }
}

/// Simple hour/minute pair so the model layer doesn't depend on Flutter.
class PlanTime {
  final int hour;
  final int minute;

  const PlanTime({required this.hour, required this.minute});

  String format() {
    final h = hour % 12 == 0 ? 12 : hour % 12;
    final m = minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }
}

class WorkoutDayPreference {
  final String day; // e.g. 'Monday'
  final PlanTime time;

  const WorkoutDayPreference({required this.day, required this.time});
}

class UserProfile {
  final double weight;
  final WeightUnit weightUnit;
  final double height;
  final HeightUnit heightUnit;
  final int age;
  final Gender gender;
  final FoodPreference foodPreference;
  final List<String> allergies;
  final FitnessGoal goal;
  final String? otherGoalDescription;
  final List<WorkoutDayPreference> workoutDays;
  final int sessionDurationMinutes;

  const UserProfile({
    required this.weight,
    required this.weightUnit,
    required this.height,
    required this.heightUnit,
    required this.age,
    required this.gender,
    required this.foodPreference,
    required this.allergies,
    required this.goal,
    this.otherGoalDescription,
    required this.workoutDays,
    required this.sessionDurationMinutes,
  });
}
