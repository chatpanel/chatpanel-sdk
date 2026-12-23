import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for Task
void main() {
  final instance = TaskBuilder();
  // TODO add properties to the builder and call build()

  group(Task, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String goal
    test('to test the property `goal`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // TaskStatus status
    test('to test the property `status`', () async {
      // TODO
    });

    // String result
    test('to test the property `result`', () async {
      // TODO
    });

    // String reason
    test('to test the property `reason`', () async {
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

    // BuiltList<TaskLogLine> log
    test('to test the property `log`', () async {
      // TODO
    });

    // Gateway 0.228.0+: the exchanges before the one now, oldest first. `goal` stays the first request and `result` the latest answer.
    // BuiltList<TaskTurnsInner> turns
    test('to test the property `turns`', () async {
      // TODO
    });

    // TaskAsk ask
    test('to test the property `ask`', () async {
      // TODO
    });

    // TaskSummary summary
    test('to test the property `summary`', () async {
      // TODO
    });

  });
}
