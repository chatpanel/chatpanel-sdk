import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for TasksStreamEvent
void main() {
  final instance = TasksStreamEventBuilder();
  // TODO add properties to the builder and call build()

  group(TasksStreamEvent, () {
    // `text` (gateway 0.191.0+) is what a running task's model is writing now — live, never stored; skip it if you only need moves.
    // String type
    test('to test the property `type`', () async {
      // TODO
    });

    // On `hello`.
    // int at
    test('to test the property `at`', () async {
      // TODO
    });

    // The task that changed
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // bool removed
    test('to test the property `removed`', () async {
      // TODO
    });

    // On `text`: the words so far in the model's current reply — its narration, or the answer it is writing. Each frame replaces the last.
    // String text
    test('to test the property `text`', () async {
      // TODO
    });

  });
}
