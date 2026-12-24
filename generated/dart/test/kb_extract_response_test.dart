import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbExtractResponse
void main() {
  final instance = KbExtractResponseBuilder();
  // TODO add properties to the builder and call build()

  group(KbExtractResponse, () {
    // BuiltList<KbExtractResult> fields
    test('to test the property `fields`', () async {
      // TODO
    });

    // Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`.
    // BuiltMap<String, JsonObject> report
    test('to test the property `report`', () async {
      // TODO
    });

    // KbReach reach
    test('to test the property `reach`', () async {
      // TODO
    });

    // The fields not reached, for the next call's `only`.
    // BuiltList<String> next
    test('to test the property `next`', () async {
      // TODO
    });

    // String model
    test('to test the property `model`', () async {
      // TODO
    });

  });
}
