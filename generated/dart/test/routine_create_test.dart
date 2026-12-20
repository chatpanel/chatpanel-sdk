import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for RoutineCreate
void main() {
  final instance = RoutineCreateBuilder();
  // TODO add properties to the builder and call build()

  group(RoutineCreate, () {
    // The person's own words — each run's goal.
    // String goal
    test('to test the property `goal`', () async {
      // TODO
    });

    // Schedule schedule
    test('to test the property `schedule`', () async {
      // TODO
    });

    // TaskApprovals approvals
    test('to test the property `approvals`', () async {
      // TODO
    });

    // The model each run uses; absent means the gateway's tasks.model.
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // String onMissed (default value: 'runOnce')
    test('to test the property `onMissed`', () async {
      // TODO
    });

    // TasksFollowUpRequestBudget budget
    test('to test the property `budget`', () async {
      // TODO
    });

  });
}
