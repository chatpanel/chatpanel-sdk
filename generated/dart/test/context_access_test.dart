import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for ContextAccess
void main() {
  final instance = ContextAccessBuilder();
  // TODO add properties to the builder and call build()

  group(ContextAccess, () {
    // Agents that may find and use it, by name; null = none.
    // BuiltList<String> agents
    test('to test the property `agents`', () async {
      // TODO
    });

    // A person's id or `group:<id>` → role.
    // BuiltMap<String, String> people
    test('to test the property `people`', () async {
      // TODO
    });

    // What a viewer sees of a ref they cannot open in its own system.
    // String noAccess
    test('to test the property `noAccess`', () async {
      // TODO
    });

  });
}
