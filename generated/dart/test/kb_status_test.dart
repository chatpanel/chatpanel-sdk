import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for KbStatus
void main() {
  final instance = KbStatusBuilder();
  // TODO add properties to the builder and call build()

  group(KbStatus, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String name
    test('to test the property `name`', () async {
      // TODO
    });

    // int v
    test('to test the property `v`', () async {
      // TODO
    });

    // int createdAt
    test('to test the property `createdAt`', () async {
      // TODO
    });

    // int updatedAt
    test('to test the property `updatedAt`', () async {
      // TODO
    });

    // int docs
    test('to test the property `docs`', () async {
      // TODO
    });

    // int chunks
    test('to test the property `chunks`', () async {
      // TODO
    });

    // int notes
    test('to test the property `notes`', () async {
      // TODO
    });

    // Notes awaiting acceptance.
    // int proposed
    test('to test the property `proposed`', () async {
      // TODO
    });

    // Documents an older reader read: a sync with `rebuild` reads them again.
    // int readBefore
    test('to test the property `readBefore`', () async {
      // TODO
    });

    // int vectors
    test('to test the property `vectors`', () async {
      // TODO
    });

    // The embedding model the vectors came from.
    // String model
    test('to test the property `model`', () async {
      // TODO
    });

    // int dims
    test('to test the property `dims`', () async {
      // TODO
    });

    // String embed
    test('to test the property `embed`', () async {
      // TODO
    });

    // int entities
    test('to test the property `entities`', () async {
      // TODO
    });

    // int edges
    test('to test the property `edges`', () async {
      // TODO
    });

    // The tightest provenance of its documents (`internal`, `web`, or empty).
    // String reach
    test('to test the property `reach`', () async {
      // TODO
    });

    // KbAccess access
    test('to test the property `access`', () async {
      // TODO
    });

    // KbInstructions instructions
    test('to test the property `instructions`', () async {
      // TODO
    });

    // KbPolicy policy
    test('to test the property `policy`', () async {
      // TODO
    });

    // KbCatalogSummary catalog
    test('to test the property `catalog`', () async {
      // TODO
    });

    // May this caller set the base's instructions (GET /v1/kb/{id} only).
    // bool canInstruct
    test('to test the property `canInstruct`', () async {
      // TODO
    });

    // BuiltList<KbDocument> documents
    test('to test the property `documents`', () async {
      // TODO
    });

    // KbRecordCounts records
    test('to test the property `records`', () async {
      // TODO
    });

    // On disk.
    // int bytes
    test('to test the property `bytes`', () async {
      // TODO
    });

    // The folder on disk — to a caller with the token only.
    // String dir
    test('to test the property `dir`', () async {
      // TODO
    });

  });
}
