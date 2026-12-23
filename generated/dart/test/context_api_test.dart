import 'package:test/test.dart';
import 'package:chatpanel/chatpanel.dart';


/// tests for ContextApi
void main() {
  final instance = Chatpanel().getContextApi();

  group(ContextApi, () {
    // Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
    //
    // A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. 
    //
    //Future<ContextProviderList> contextConfigureProviders(BuiltList<ContextProviderEdit> contextProviderEdit) async
    test('test contextConfigureProviders', () async {
      // TODO
    });

    // The cloud profiles on the gateway's computer a source can sign with — names, never a key.
    //
    // Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. 
    //
    //Future<CloudProfileList> contextProfiles() async
    test('test contextProfiles', () async {
      // TODO
    });

    // The providers a context search can name — built in and configured — and how each is (never a key or a token).
    //
    //Future<ContextProviderList> contextProviders() async
    test('test contextProviders', () async {
      // TODO
    });

    // One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
    //
    // `sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.  Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. 
    //
    //Future<ContextResponse> contextSearch(ContextRequest contextRequest, { String xChatPanelSources }) async
    test('test contextSearch', () async {
      // TODO
    });

    // Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
    //
    //Future<BuiltMap<String, JsonObject>> contextSyncBucket(String id) async
    test('test contextSyncBucket', () async {
      // TODO
    });

    // One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.
    //
    //Future<ContextTestProvider200Response> contextTestProvider(String id) async
    test('test contextTestProvider', () async {
      // TODO
    });

    // Put a document into a team bucket under its prefix (then a builder indexes it).
    //
    //Future<ContextUploadToBucket200Response> contextUploadToBucket(String id, ContextUploadToBucketRequest contextUploadToBucketRequest) async
    test('test contextUploadToBucket', () async {
      // TODO
    });

  });
}
