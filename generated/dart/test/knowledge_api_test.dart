import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for KnowledgeApi
void main() {
  final instance = Chatpanel().getKnowledgeApi();

  group(KnowledgeApi, () {
    // Who may use a base — every agent, or the ones named.
    //
    //Future<KbAccessResponse> knowledgeAccess(String id) async
    test('test knowledgeAccess', () async {
      // TODO
    });

    // Add a document — bytes, a path on this machine, a URL, or text — and index it.
    //
    // One of four sources: `name` + `data` (the file, base64, up to 64 MB — a PDF, DOCX, XLSX, PPTX, ODF, Markdown or text, parsed in the extract worker); `path` (a file or folder on this machine, walked with the same refusals the `files` tool applies — credential stores withheld and named, `node_modules` and hidden folders skipped, documents up to 64 MB; TOKEN-GATED: a path is a read on the machine, so it is 403 to a caller without the token or the extension origin); `url` (a public page through the `read` capability); `text`. A VIDEO OR AUDIO FILE, by `path` or by `url`, is added as what it says (gateway 0.184.0+): its captions when its site has them, else its sound through this gateway's speech-to-text. That can take minutes: past `waitMs` the answer is 202 with how far it is, the document joins the base when it is done, and the same request again asks after the same job. The same bytes added again REPLACE the document. Passages are chunked by the document's own headings with page citations, indexed by words and in the graph, and embedded when the embedder's model is on disk (`embedded` says how many); the report is rewritten. 
    //
    //Future<KbAddResponse> knowledgeAdd(String id, KbAddRequest kbAddRequest) async
    test('test knowledgeAdd', () async {
      // TODO
    });

    // Create a knowledge base (or return the one with that id).
    //
    // A base is a folder under `~/.chatpanel/kb/<id>/` (manifest, passages, notes, vectors, a Markdown report) — a projection over the documents added to it, rebuildable from them. `embed: off` keeps it on words and the graph only. 201 when created, 200 with `existed` when the id was already there. 
    //
    //Future<KbStatusResponse> knowledgeCreate(KbCreateRequest kbCreateRequest) async
    test('test knowledgeCreate', () async {
      // TODO
    });

    // Delete a base and its folder.
    //
    //Future<KbOkResponse> knowledgeDelete(String id) async
    test('test knowledgeDelete', () async {
      // TODO
    });

    // The documents in a base.
    //
    //Future<KbDocuments> knowledgeDocuments(String id) async
    test('test knowledgeDocuments', () async {
      // TODO
    });

    // Embed every passage that has no vector yet, and say where the embedder stands.
    //
    //Future<KbEmbedResponse> knowledgeEmbed(String id, { JsonObject body }) async
    test('test knowledgeEmbed', () async {
      // TODO
    });

    // Walk the graph one step from a node — the passages it reaches and why, the names to step to (toward `query`), its neighbours up to `hops` away — or the path between two.
    //
    //Future<KbGraphResponse> knowledgeGraph(String id, KbGraphRequest kbGraphRequest) async
    test('test knowledgeGraph', () async {
      // TODO
    });

    // How a model should answer from a base — its administrator's instructions, or null.
    //
    // Anyone the base is granted to reads them; they also come with the base's status (`kb.instructions`) and every search answer (`instructions`), so a client that only attaches the base gets them. A person's own instructions for a base live in their settings (`ui.kbPrompts`) and are layered after these, unless `personal` is `off`. 
    //
    //Future<KbInstructionsResponse> knowledgeInstructions(String id) async
    test('test knowledgeInstructions', () async {
      // TODO
    });

    // Everything in the Library as a list by kind — videos, meetings, notes, chats — newest first, found by words of the title.
    //
    // The person's meetings, notes and chats are listed only for a caller who may read `/v1/history`; anyone else gets the videos. Open one with `GET /v1/kb/{id}/documents/{doc}` and its id. Another base answers 404: its documents are in `GET /v1/kb/{id}`. 
    //
    //Future<KbItems> knowledgeItems(String id, { String kind, String q, int offset, int limit }) async
    test('test knowledgeItems', () async {
      // TODO
    });

    // The knowledge bases on this machine.
    //
    // Each base with its id, name, document count, vector count and model. Loads no passages. `view=card` (gateway 0.147.0) answers `cards` instead — every base's library card in one answer (counts, type mix, the largest sections, health, a team base's revision and where its bucket is) — and, for the owner, `remote`: the bases of the other gateways configured as context providers, each group tagged with its gateway. 
    //
    //Future<KbList> knowledgeList({ String view }) async
    test('test knowledgeList', () async {
      // TODO
    });

    // File a note — a fact, a summary, a correction — cited to passages; proposed until accepted.
    //
    // How a base improves over time. A note is indexed and searched as its own lane and shown with its status; `status: accepted` is honoured only from a caller with the token (the person, or a client acting for them) — any other caller's note is filed as `proposed`. Unknown cites are dropped. 
    //
    //Future<KbNoteResponse> knowledgeNote(String id, KbNoteRequest kbNoteRequest) async
    test('test knowledgeNote', () async {
      // TODO
    });

    // Accept a proposed note, withdraw it to proposed, or remove it.
    //
    //Future<KbNoteResponse> knowledgeNoteStatus(String id, String note, KbNoteStatusRequest kbNoteStatusRequest) async
    test('test knowledgeNoteStatus', () async {
      // TODO
    });

    // The notes filed into a base.
    //
    //Future<KbNotes> knowledgeNotes(String id) async
    test('test knowledgeNotes', () async {
      // TODO
    });

    // The table of contents a document's headings imply — every section once, with where it starts.
    //
    //Future<KbOutline> knowledgeOutline(String id, { String doc }) async
    test('test knowledgeOutline', () async {
      // TODO
    });

    // One page of a document, from the index.
    //
    //Future<KbPage> knowledgePage(String id, String doc, { int page }) async
    test('test knowledgePage', () async {
      // TODO
    });

    // One bar per page of a document — passages, characters, forms (prose, list, table) and the printed page label.
    //
    //Future<KbPageStrip> knowledgePages(String id, { String doc }) async
    test('test knowledgePages', () async {
      // TODO
    });

    // One passage by id, with its citation.
    //
    //Future<KbPassage> knowledgePassage(String id, String passage) async
    test('test knowledgePassage', () async {
      // TODO
    });

    // Remove a document, its passages and vectors (notes keep their text and lose the cite).
    //
    //Future<KbStatusResponse> knowledgeRemoveDocument(String id, String doc) async
    test('test knowledgeRemoveDocument', () async {
      // TODO
    });

    // Rename a base — the owner's act (this gateway's token).
    //
    // The name is what a person calls the base (`@name` in a chat); a base made from an uploaded file starts with the file's name. Whitespace is collapsed; 1–120 characters. The id never changes, so binders, chats and agent grants keep pointing at the base. A team base answers 409 `read_only`: its name is its bucket's. 
    //
    //Future<KbStatusResponse> knowledgeRename(String id, KnowledgeRenameRequest knowledgeRenameRequest) async
    test('test knowledgeRename', () async {
      // TODO
    });

    // The base written down as Markdown — documents with outlines, the entities that bind them, the communities, the notes.
    //
    //Future<String> knowledgeReport(String id) async
    test('test knowledgeReport', () async {
      // TODO
    });

    // The bounded loop over a base — framed, searched, read, checked once, asked when ambiguous — as one cited block for a model.
    //
    // The harness's loop (events kb-research.js), not a model's tool calls: a whole-document ask (\"what is this about\") reads the outline and the opening of each section; a focused one searches, reads the best passages grouped by document in page order, and — with `model` (TOKEN-GATED: the check runs on this gateway's own chat route) — asks that model once whether what was read answers it, then searches once more for what it says is missing. When the hits split evenly across documents and the question names none, the answer is `ask` (which document?) instead of a guess; call again with `answer` to go on, or `ask: false` to never pause. `attachment` is the block a client attaches before the question (`kind: prefetch`), `null` when nothing matched beyond the plain statement. 
    //
    //Future<KbResearchResponse> knowledgeResearch(String id, KbResearchRequest kbResearchRequest) async
    test('test knowledgeResearch', () async {
      // TODO
    });

    // Show a document, a kept folder or the base's own folder in the file manager of the computer the gateway runs on.
    //
    // Ids in, never a path: the gateway resolves the path from the base's own records and opens Finder / Explorer / the Linux file manager without a shell. A LOCAL action — the owner's client on this computer only (403 without the token, 501 `local_only` from a linked device or a remote gateway's members, 403 `confined` under `--confined`); a team base has nothing on disk (409 `not_on_disk`); a file moved since the last sync is 410 `gone`. 
    //
    //Future<KbRevealResponse> knowledgeReveal(String id, { KbRevealRequest kbRevealRequest }) async
    test('test knowledgeReveal', () async {
      // TODO
    });

    // The passages that answer a question — words, meaning and graph fused, a reranker on top, each with its citation.
    //
    // The words in up to four query shapes (BM25), the meaning when the base has vectors (the query embedded by the same model), the graph's one-hop expansion of the best hits (a passage sharing a name or a section with a hit, and `via` says which), and the notes as their own lane — fused by Reciprocal Rank Fusion with the graph at half weight, then the gateway's reranker fused in (never substituted). Each result carries `lanes` (which found it), `scores` (each lane's own, comparable within one query) and `cite` as the model is told to write it (`[report.pdf p.12]`). `docs` scopes to documents; `queries` adds the caller's own phrasings. 
    //
    //Future<KbSearchResponse> knowledgeSearch(String id, KbSearchRequest kbSearchRequest) async
    test('test knowledgeSearch', () async {
      // TODO
    });

    // Grant a base to every agent or to the ones named — the owner's act.
    //
    // Grants (docs/knowledge-base.md §3, \"knowledge is granted like skills\"): a caller with the token or the extension's origin is the owner and reaches every base; any other caller names itself (`X-ChatPanel-Agent: claude`, or `?agent=`) — the gateway's own MCP server sends the connected client's name — and reaches the bases whose `access.agents` is `all` (the default) or names it. `GET /v1/kb` lists only those; a base not granted reads as 404 to that caller. 
    //
    //Future<KbAccessResponse> knowledgeSetAccess(String id, KbAccessRequest kbAccessRequest) async
    test('test knowledgeSetAccess', () async {
      // TODO
    });

    // Set a base's instructions — the administrator's act (this gateway's token).
    //
    // Either part may be sent alone: `text` ('' clears it, at most 4000 characters) and `personal` (`allow`, the default, or `off` — a person's own instructions are then not sent with this base). A member of a hosted gateway cannot change them. A team base copied from its bucket answers 409 `read_only`: its builder sets them. 
    //
    //Future<KbInstructionsResponse> knowledgeSetInstructions(String id, KbInstructionsRequest kbInstructionsRequest) async
    test('test knowledgeSetInstructions', () async {
      // TODO
    });

    // What a base holds — its documents, passages, notes, vectors, entities and connections.
    //
    //Future<KbStatusResponse> knowledgeStatus(String id) async
    test('test knowledgeStatus', () async {
      // TODO
    });

    // Keep a folder in a base — read only what is new or changed, drop what is gone.
    //
    // A folder becomes a SOURCE of its base (events kb-folder-sync.js). The first sync makes the base when it does not exist (named after the folder) and reads every file once; each later sync lists the folder — sizes and times, nothing opened — and reads only new and changed files, a changed file REPLACING its document (its id is fixed by its path), a deleted one leaving the base. The walk refuses what a first add refuses: credential stores named as withheld, links out of the folder, the size and count limits. A path is a read on this machine, so this is the owner's only. 
    //
    //Future<KnowledgeSync200Response> knowledgeSync(String id, KnowledgeSyncRequest knowledgeSyncRequest) async
    test('test knowledgeSync', () async {
      // TODO
    });

    // The whole graph for a map — documents, sections, topics, notes and the top entities, the edges among them, the communities.
    //
    // The Library (`chap-library`, gateway 0.184.0) answers with everything it holds: the names its videos and the person's meetings, notes and chats share, and each of those things as an `items` row `near` the names it says. The person's records are there only for a caller who may read `/v1/history`; anyone else gets the videos. 
    //
    //Future<KbWholeGraph> knowledgeWholeGraph(String id, { int limit }) async
    test('test knowledgeWholeGraph', () async {
      // TODO
    });

  });
}
