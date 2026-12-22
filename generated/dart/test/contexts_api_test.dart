import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for ContextsApi
void main() {
  final instance = Chatpanel().getContextsApi();

  group(ContextsApi, () {
    // Make a context.
    //
    //Future<InlineObject> contextsCreate(ContextEdit contextEdit) async
    test('test contextsCreate', () async {
      // TODO
    });

    // Rename a context, or change its colour, what it is about or its keywords.
    //
    //Future<InlineObject> contextsEdit(String contextId, ContextEdit contextEdit) async
    test('test contextsEdit', () async {
      // TODO
    });

    // A context and what it holds — each item by id, kind and title, never its body.
    //
    //Future<ContextsGet200Response> contextsGet(String contextId) async
    test('test contextsGet', () async {
      // TODO
    });

    // Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
    //
    // One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 
    //
    //Future<InlineObject> contextsItems(String contextId, ContextsItemsRequest contextsItemsRequest) async
    test('test contextsItems', () async {
      // TODO
    });

    // The person's contexts — what their chats, notes and meetings are about — with what each holds.
    //
    // A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 
    //
    //Future<ContextsList200Response> contextsList() async
    test('test contextsList', () async {
      // TODO
    });

    // Share a context with people or groups by role, or take them off (null). Needs the manage role.
    //
    //Future<InlineObject> contextsPeople(String contextId, BuiltMap<String, String?> requestBody) async
    test('test contextsPeople', () async {
      // TODO
    });

    // Delete a context. Its chats, notes and meetings stay.
    //
    //Future<ContextsRemove200Response> contextsRemove(String contextId) async
    test('test contextsRemove', () async {
      // TODO
    });

    // Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).
    //
    // A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 
    //
    //Future<InlineObject> contextsResources(String contextId, ContextsResourcesRequest contextsResourcesRequest) async
    test('test contextsResources', () async {
      // TODO
    });

    // What a turn inside a context searches (its item ids) and the one line it is told.
    //
    //Future<ContextsScope200Response> contextsScope(String contextId) async
    test('test contextsScope', () async {
      // TODO
    });

    // Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
    //
    // By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 
    //
    //Future<ContextsSuggest200Response> contextsSuggest(ContextsSuggestRequest contextsSuggestRequest) async
    test('test contextsSuggest', () async {
      // TODO
    });

    // What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.
    //
    // For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 
    //
    //Future<ContextsTurn200Response> contextsTurn(String chat, { String named, String closed }) async
    test('test contextsTurn', () async {
      // TODO
    });

  });
}
