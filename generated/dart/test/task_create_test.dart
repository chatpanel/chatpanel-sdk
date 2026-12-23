import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for TaskCreate
void main() {
  final instance = TaskCreateBuilder();
  // TODO add properties to the builder and call build()

  group(TaskCreate, () {
    // The person's own words.
    // String goal
    test('to test the property `goal`', () async {
      // TODO
    });

    // The model to run it with; absent means the gateway's tasks.model.
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // String from (default value: 'panel')
    test('to test the property `from`', () async {
      // TODO
    });

    // TaskApprovals approvals
    test('to test the property `approvals`', () async {
      // TODO
    });

    // TaskBrowser browser
    test('to test the property `browser`', () async {
      // TODO
    });

    // Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead.
    // String sources
    test('to test the property `sources`', () async {
      // TODO
    });

    // TaskCreateBudget budget
    test('to test the property `budget`', () async {
      // TODO
    });

  });
}
