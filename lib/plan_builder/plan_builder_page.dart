import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'plan_builder_state.dart';
import 'steps/body_info_step.dart';
import 'steps/diet_step.dart';
import 'steps/goal_step.dart';
import 'steps/schedule_step.dart';

class PlanBuilderPage extends StatefulWidget {
  const PlanBuilderPage({Key? key}) : super(key: key);

  @override
  State<PlanBuilderPage> createState() => _PlanBuilderPageState();
}

class _PlanBuilderPageState extends State<PlanBuilderPage> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  late final PlanBuilderState _state;

  static const _stepCount = 4;

  @override
  void initState() {
    super.initState();
    _state = PlanBuilderState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool _isCurrentStepValid() {
    switch (_currentStep) {
      case 0:
        return _state.isBodyInfoValid;
      case 1:
        return _state.isDietValid;
      case 2:
        return _state.isGoalValid;
      case 3:
        return _state.isScheduleValid;
      default:
        return false;
    }
  }

  void _goNext() {
    if (!_isCurrentStepValid()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete this step to continue.')),
      );
      return;
    }

    if (_currentStep == _stepCount - 1) {
      context.go('/planBuilder/generating', extra: _state.buildProfile());
      return;
    }

    setState(() => _currentStep++);
    _pageController.animateToPage(
      _currentStep,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  void _goBack() {
    if (_currentStep == 0) {
      context.go('/workoutPlanSelection');
      return;
    }
    setState(() => _currentStep--);
    _pageController.animateToPage(
      _currentStep,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _state,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _goBack,
          ),
          title: const Text('Build Your Weekly Plan'),
          backgroundColor: Colors.teal,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: List.generate(_stepCount, (i) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.only(right: i == _stepCount - 1 ? 0 : 6),
                      height: 6,
                      decoration: BoxDecoration(
                        color: i <= _currentStep ? Colors.teal : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  BodyInfoStep(),
                  DietStep(),
                  GoalStep(),
                  ScheduleStep(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _goNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    _currentStep == _stepCount - 1 ? 'Generate My Plan' : 'Next',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
