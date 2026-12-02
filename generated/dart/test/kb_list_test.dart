import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbList
void main() {
  final instance = KbListBuilder();
  // TODO add properties to the builder and call build()

  group(KbList, () {
    // With `view=card` (gateway 0.147.0).
    // BuiltList<KbCard> cards
    test('to test the property `cards`', () async {
      // TODO
    });

    // With `view=card`, for the owner: each configured gateway's bases, or why it did not answer.
    // BuiltList<KbListRemoteInner> remote
    test('to test the property `remote`', () async {
      // TODO
    });

    // BuiltList<KbListKbsInner> kbs
    test('to test the property `kbs`', () async {
      // TODO
    });

  });
}
