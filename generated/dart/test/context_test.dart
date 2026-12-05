import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';

// tests for Context
void main() {
  final instance = ContextBuilder();
  // TODO add properties to the builder and call build()

  group(Context, () {
    // String id
    test('to test the property `id`', () async {
      // TODO
    });

    // String title
    test('to test the property `title`', () async {
      // TODO
    });

    // String color
    test('to test the property `color`', () async {
      // TODO
    });

    // String about
    test('to test the property `about`', () async {
      // TODO
    });

    // BuiltList<String> keywords
    test('to test the property `keywords`', () async {
      // TODO
    });

    // ContextCounts counts
    test('to test the property `counts`', () async {
      // TODO
    });

    // The newest item's time (ms).
    // int last
    test('to test the property `last`', () async {
      // TODO
    });

    // int updatedAt
    test('to test the property `updatedAt`', () async {
      // TODO
    });

    // How Chap answers inside it (v2, 0.156.0) — empty for a caller without read.
    // String instructions
    test('to test the property `instructions`', () async {
      // TODO
    });

    // What it points at, by reference (v2). A ref the caller cannot open in its own system is `locked` (name only) or absent (hidden), as the context's creator chose.
    // BuiltList<ContextRef> refs
    test('to test the property `refs`', () async {
      // TODO
    });

    // The MCP servers a turn inside it may find; null = every one (v2).
    // BuiltList<String> mcpServers
    test('to test the property `mcpServers`', () async {
      // TODO
    });

    // The skills a turn inside it may find; null = every one (v2).
    // BuiltList<String> skills
    test('to test the property `skills`', () async {
      // TODO
    });

    // ContextAccess access
    test('to test the property `access`', () async {
      // TODO
    });

  });
}
