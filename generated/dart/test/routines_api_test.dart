import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for RoutinesApi
void main() {
  final instance = Chatpanel().getRoutinesApi();

  group(RoutinesApi, () {
    // Make a routine — a goal the task host starts as a fresh task on a schedule.
    //
    // Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 
    //
    //Future<InlineObject1> routinesCreate(RoutineCreate routineCreate) async
    test('test routinesCreate', () async {
      // TODO
    });

    // Delete a routine. The tasks it started stay.
    //
    //Future<PrefsDelete200Response> routinesDelete(String routineId) async
    test('test routinesDelete', () async {
      // TODO
    });

    // One routine, with its goal.
    //
    //Future<InlineObject1> routinesGet(String routineId) async
    test('test routinesGet', () async {
      // TODO
    });

    // Routines, oldest first, as list rows — no goal.
    //
    //Future<RoutinesList200Response> routinesList() async
    test('test routinesList', () async {
      // TODO
    });

    // Start a run now. The schedule stays where it was; a run still going is a 409.
    //
    //Future<RoutinesRun200Response> routinesRun(String routineId) async
    test('test routinesRun', () async {
      // TODO
    });

    // Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.
    //
    // Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.
    //
    //Future<InlineObject1> routinesUpdate(String routineId, RoutinePatch routinePatch) async
    test('test routinesUpdate', () async {
      // TODO
    });

  });
}
