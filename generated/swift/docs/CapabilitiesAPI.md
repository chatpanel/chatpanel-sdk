# CapabilitiesAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**capabilitiesDecide**](CapabilitiesAPI.md#capabilitiesdecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
[**capabilitiesDeleteKeptAudio**](CapabilitiesAPI.md#capabilitiesdeletekeptaudio) | **DELETE** /v1/stt/kept | Delete all the kept audio.
[**capabilitiesDetect**](CapabilitiesAPI.md#capabilitiesdetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores.
[**capabilitiesDictationEdit**](CapabilitiesAPI.md#capabilitiesdictationedit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
[**capabilitiesDictationEditStatus**](CapabilitiesAPI.md#capabilitiesdictationeditstatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly.
[**capabilitiesEmbed**](CapabilitiesAPI.md#capabilitiesembed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.
[**capabilitiesForgetKeptAudio**](CapabilitiesAPI.md#capabilitiesforgetkeptaudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings.
[**capabilitiesKeptAudio**](CapabilitiesAPI.md#capabilitieskeptaudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where.
[**capabilitiesList**](CapabilitiesAPI.md#capabilitieslist) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state.
[**capabilitiesRerank**](CapabilitiesAPI.md#capabilitiesrerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model.


# **capabilitiesDecide**
```swift
    open class func capabilitiesDecide(decideRequest: DecideRequest, completion: @escaping (_ data: DecideResponse?, _ error: Error?) -> Void)
```

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel's `decide` signature (docs/capability-endpoints.md §4.2): `state` is the text judged, `questions` are keyed by identifier — a `choice` picks one of its `options`, a `score` places the state on `options` read as an ordered rubric, a `noul` is yes/no. Served BY PROXY through the adapter the config names: the `opendecision` container started under Settings › Runtime (TypeSafe's `/v1/systemone` shape, loopback-only), or a server `capabilities.decide` names (a Jev endpoint with a token, another gateway). `calibrated` in the response says whether `p` may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as `/v1/rerank`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let decideRequest = DecideRequest(state: "state_example", questions: "TODO", model: "model_example", budgetMs: 123) // DecideRequest | 

// Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
CapabilitiesAPI.capabilitiesDecide(decideRequest: decideRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **decideRequest** | [**DecideRequest**](DecideRequest.md) |  | 

### Return type

[**DecideResponse**](DecideResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesDeleteKeptAudio**
```swift
    open class func capabilitiesDeleteKeptAudio(completion: @escaping (_ data: CapabilitiesDeleteKeptAudio200Response?, _ error: Error?) -> Void)
```

Delete all the kept audio.

Removes every kept session's folder. A session still being recorded is not cut: it is counted in `skipped` and kept until it ends. Local only. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Delete all the kept audio.
CapabilitiesAPI.capabilitiesDeleteKeptAudio() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesDetect**
```swift
    open class func capabilitiesDetect(detectRequest: DetectRequest, completion: @escaping (_ data: DetectResponse?, _ error: Error?) -> Void)
```

Find entities in text — the model's own labels, with offsets and scores.

The standard `detect` signature over the in-process entity detector. Labels are the model's own (`private_person`, `PER`, `GIVENNAME`…) — the client maps them; the vocabulary is listed by `GET /v1/capabilities`. `budgetMs` is refused (503 `over_budget`) from the provider's own latency record before the model runs, never missed. An engine that is still loading answers 503 `detector_unready`; an empty `entities` on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let detectRequest = DetectRequest(text: "text_example", model: "model_example", labels: ["labels_example"], budgetMs: 123, strict: false) // DetectRequest | 

// Find entities in text — the model's own labels, with offsets and scores.
CapabilitiesAPI.capabilitiesDetect(detectRequest: detectRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **detectRequest** | [**DetectRequest**](DetectRequest.md) |  | 

### Return type

[**DetectResponse**](DetectResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesDictationEdit**
```swift
    open class func capabilitiesDictationEdit(dictationEditRequest: DictationEditRequest, completion: @escaping (_ data: DictationEditResponse?, _ error: Error?) -> Void)
```

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel's narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: `text` (the usual case), `scratch`, `replace`, `change`, `rename_speaker`, `language`, `transform` (a rewrite request) or `transform_stop`. It never generates text: the words of an edit are the utterance's own. The CLIENT applies the decision with `@chatpanel/events` `dictation-edit.js`, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when `dictationEdit.enabled` is false, and on any failure the answer is `text` — the words written as heard. The npm gateway runs the model; the standalone binary answers `text` with `state: error`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let dictationEditRequest = DictationEditRequest(utterance: "utterance_example", text: "text_example", session: "session_example", capture: "capture_example") // DictationEditRequest | 

// What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
CapabilitiesAPI.capabilitiesDictationEdit(dictationEditRequest: dictationEditRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md) |  | 

### Return type

[**DictationEditResponse**](DictationEditResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesDictationEditStatus**
```swift
    open class func capabilitiesDictationEditStatus(completion: @escaping (_ data: DictationEditStatus?, _ error: Error?) -> Void)
```

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine's state (`ready`, `loading`, `downloading`, `error` with its reason, `off` until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// Whether spoken edits work right now — for a settings page to say plainly.
CapabilitiesAPI.capabilitiesDictationEditStatus() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DictationEditStatus**](DictationEditStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesEmbed**
```swift
    open class func capabilitiesEmbed(embedRequest: EmbedRequest, completion: @escaping (_ data: EmbedResponse?, _ error: Error?) -> Void)
```

One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.

The `embed` capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (`Xenova/multilingual-e5-small` by default, 384 dimensions, q8 on the ONNX runtime; `Xenova/all-MiniLM-L6-v2` as the lighter English-only pick) — or by the server `capabilities.embed` names, through its adapter. `input` is a string or up to 256 strings; `kind` says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 `provider_warming` while the model downloads (the first call starts it; a caller is never held), 404 `no_provider` when it is turned off (`capabilities.embed.provider = none`), `budgetMs` refused from the record like every capability. The knowledge base (`/v1/kb`) uses this for its vector lane; it works on words and the graph until the model is on disk. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let embedRequest = EmbedRequest(input: EmbedRequest_input(), model: "model_example", kind: "kind_example", budgetMs: 123) // EmbedRequest | 

// One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.
CapabilitiesAPI.capabilitiesEmbed(embedRequest: embedRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **embedRequest** | [**EmbedRequest**](EmbedRequest.md) |  | 

### Return type

[**EmbedResponse**](EmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesForgetKeptAudio**
```swift
    open class func capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest: CapabilitiesForgetKeptAudioRequest, completion: @escaping (_ data: KeptAudioRemoved?, _ error: Error?) -> Void)
```

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to `PUT /v1/history/records` does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (`recording`), and one that could not be removed is counted in `failed` and tried again at the next deletion or sweep. Ask only a gateway whose `GET /v1/stt/kept` says `forgets`. Local only. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let capabilitiesForgetKeptAudioRequest = capabilities_forgetKeptAudio_request(records: ["records_example"]) // CapabilitiesForgetKeptAudioRequest | 

// Delete the audio kept of these meetings.
CapabilitiesAPI.capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest: capabilitiesForgetKeptAudioRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md) |  | 

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesKeptAudio**
```swift
    open class func capabilitiesKeptAudio(completion: @escaping (_ data: KeptAudio?, _ error: Error?) -> Void)
```

The audio the person chose to keep — how much, and where.

With Settings › Speech \"Keep the audio of recordings and dictations\" on (off unless turned on), a client opens each speech session with `keep: true` and the gateway keeps that session on this computer: `audio.wav` (16 kHz mono), `events.jsonl` (its lines and the voice edits decided on it) and `session.json`, one folder per session under `folder` (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The audio the person chose to keep — how much, and where.
CapabilitiesAPI.capabilitiesKeptAudio() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**KeptAudio**](KeptAudio.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesList**
```swift
    open class func capabilitiesList(completion: @escaping (_ data: CapabilitiesDocument?, _ error: Error?) -> Void)
```

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (`detect`, `stt`, `tts` today; `decide`, `rerank`, `embed` as they land), each at its standard route, with the models it can serve, the loaded model's own label vocabulary (`detect`), the measured latency record, and the runtime's state. Never loads a model. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// What this provider can do — which capabilities, models, measured cost and runtime state.
CapabilitiesAPI.capabilitiesList() { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CapabilitiesDocument**](CapabilitiesDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **capabilitiesRerank**
```swift
    open class func capabilitiesRerank(rerankRequest: RerankRequest, completion: @escaping (_ data: RerankResponse?, _ error: Error?) -> Void)
```

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the `reranker` container started under Settings › Runtime (Text Embeddings Inference with `BAAI/bge-reranker-v2-m3`, loopback-only), or the server `capabilities.rerank` names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 `bad_shape`, never a bad order). `budgetMs` is refused (503 `over_budget`) from the gateway's own latency record before dialling. 404 `no_provider` until a provider is configured; 503 `provider_unavailable` when it does not answer. `GET /v1/capabilities` lists it only while configured. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let rerankRequest = RerankRequest(query: "query_example", documents: ["documents_example"], topN: 123, model: "model_example", budgetMs: 123) // RerankRequest | 

// Order documents by relevance to a query — a cross-encoder, no language model.
CapabilitiesAPI.capabilitiesRerank(rerankRequest: rerankRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **rerankRequest** | [**RerankRequest**](RerankRequest.md) |  | 

### Return type

[**RerankResponse**](RerankResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

