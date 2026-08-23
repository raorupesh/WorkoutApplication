import 'package:flutter/foundation.dart';

import '../models/user_profile_model.dart';

const List<String> kWeekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const List<String> kCommonAllergies = [
  'Nuts',
  'Dairy',
  'Gluten',
  'Soy',
  'Shellfish',
  'Eggs',
];

/// Holds the in-progress answers for the plan-builder wizard.
///
/// Scoped to the wizard flow only (created fresh each time the flow is
/// entered) — nothing here is persisted yet, per the "functionality first"
/// direction; a save/DB layer can read a completed [UserProfile] out of
/// this later without changing the step UIs.
class PlanBuilderState extends ChangeNotifier {
  double? weight;
  WeightUnit weightUnit = WeightUnit.kg;
  double? height;
  HeightUnit heightUnit = HeightUnit.cm;
  int? age;
  Gender? gender;

  FoodPreference? foodPreference;
  final Set<String> allergies = {};
  String customAllergy = '';

  FitnessGoal? goal;
  String otherGoalDescription = '';

  final Map<String, PlanTime> dayTimes = {};
  int sessionDurationMinutes = 45;

  void setWeight(double? value) {
    weight = value;
    notifyListeners();
  }

  void setWeightUnit(WeightUnit unit) {
    weightUnit = unit;
    notifyListeners();
  }

  void setHeight(double? value) {
    height = value;
    notifyListeners();
  }

  void setHeightUnit(HeightUnit unit) {
    heightUnit = unit;
    notifyListeners();
  }

  void setAge(int? value) {
    age = value;
    notifyListeners();
  }

  void setGender(Gender value) {
    gender = value;
    notifyListeners();
  }

  void setFoodPreference(FoodPreference value) {
    foodPreference = value;
    notifyListeners();
  }

  void toggleAllergy(String value) {
    if (allergies.contains(value)) {
      allergies.remove(value);
    } else {
      allergies.add(value);
    }
    notifyListeners();
  }

  void setCustomAllergy(String value) {
    customAllergy = value;
    notifyListeners();
  }

  void setGoal(FitnessGoal value) {
    goal = value;
    notifyListeners();
  }

  void setOtherGoalDescription(String value) {
    otherGoalDescription = value;
    notifyListeners();
  }

  void toggleDay(String day) {
    if (dayTimes.containsKey(day)) {
      dayTimes.remove(day);
    } else {
      dayTimes[day] = const PlanTime(hour: 18, minute: 0);
    }
    notifyListeners();
  }

  void setTimeForDay(String day, PlanTime time) {
    if (!dayTimes.containsKey(day)) return;
    dayTimes[day] = time;
    notifyListeners();
  }

  void setSessionDuration(int minutes) {
    sessionDurationMinutes = minutes;
    notifyListeners();
  }

  bool get isBodyInfoValid =>
      weight != null &&
      weight! > 0 &&
      height != null &&
      height! > 0 &&
      age != null &&
      age! > 0 &&
      gender != null;

  bool get isDietValid => foodPreference != null;

  bool get isGoalValid =>
      goal != null &&
      (goal != FitnessGoal.other || otherGoalDescription.trim().isNotEmpty);

  bool get isScheduleValid => dayTimes.isNotEmpty;

  List<String> get resolvedAllergies => [
        ...allergies,
        if (customAllergy.trim().isNotEmpty) customAllergy.trim(),
      ];

  UserProfile buildProfile() {
    final orderedDays = kWeekdays.where(dayTimes.containsKey).toList();
    return UserProfile(
      weight: weight!,
      weightUnit: weightUnit,
      height: height!,
      heightUnit: heightUnit,
      age: age!,
      gender: gender!,
      foodPreference: foodPreference!,
      allergies: resolvedAllergies,
      goal: goal!,
      otherGoalDescription:
          goal == FitnessGoal.other ? otherGoalDescription.trim() : null,
      workoutDays: orderedDays
          .map((d) => WorkoutDayPreference(day: d, time: dayTimes[d]!))
          .toList(),
      sessionDurationMinutes: sessionDurationMinutes,
    );
  }
}
