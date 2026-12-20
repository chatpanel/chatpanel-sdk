import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbScore
void main() {
  final instance = KbScoreBuilder();
  // TODO add properties to the builder and call build()

  group(KbScore, () {
    // BuiltList<KbScoreRowsInner> rows
    test('to test the property `rows`', () async {
      // TODO
    });

    // `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage.
    // BuiltMap<String, JsonObject> report
    test('to test the property `report`', () async {
      // TODO
    });

    // Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost.
    // BuiltMap<String, JsonObject> change
    test('to test the property `change`', () async {
      // TODO
    });

  });
}
