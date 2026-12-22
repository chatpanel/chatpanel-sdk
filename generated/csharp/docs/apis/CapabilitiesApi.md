# ChatPanel.Sdk.Api.CapabilitiesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**CapabilitiesDecide**](CapabilitiesApi.md#capabilitiesdecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**CapabilitiesDeleteKeptAudio**](CapabilitiesApi.md#capabilitiesdeletekeptaudio) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**CapabilitiesDetect**](CapabilitiesApi.md#capabilitiesdetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**CapabilitiesDictationEdit**](CapabilitiesApi.md#capabilitiesdictationedit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**CapabilitiesDictationEditStatus**](CapabilitiesApi.md#capabilitiesdictationeditstatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**CapabilitiesEmbed**](CapabilitiesApi.md#capabilitiesembed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**CapabilitiesForgetKeptAudio**](CapabilitiesApi.md#capabilitiesforgetkeptaudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**CapabilitiesKeptAudio**](CapabilitiesApi.md#capabilitieskeptaudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**CapabilitiesList**](CapabilitiesApi.md#capabilitieslist) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**CapabilitiesRerank**](CapabilitiesApi.md#capabilitiesrerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |

<a id="capabilitiesdecide"></a>
# **CapabilitiesDecide**
> DecideResponse CapabilitiesDecide (DecideRequest decideRequest)

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel's `decide` signature (docs/capability-endpoints.md §4.2): `state` is the text judged, `questions` are keyed by identifier — a `choice` picks one of its `options`, a `score` places the state on `options` read as an ordered rubric, a `noul` is yes/no. Served BY PROXY through the adapter the config names: the `opendecision` container started under Settings › Runtime (TypeSafe's `/v1/systemone` shape, loopback-only), or a server `capabilities.decide` names (a Jev endpoint with a token, another gateway). `calibrated` in the response says whether `p` may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as `/v1/rerank`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **decideRequest** | [**DecideRequest**](DecideRequest.md) |  |  |

### Return type

[**DecideResponse**](DecideResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | An answer per question. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No decision model is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesdeletekeptaudio"></a>
# **CapabilitiesDeleteKeptAudio**
> CapabilitiesDeleteKeptAudio200Response CapabilitiesDeleteKeptAudio ()

Delete all the kept audio.

Removes every kept session's folder. A session still being recorded is not cut: it is counted in `skipped` and kept until it ends. Local only. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | How many were deleted, and how many were still recording. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesdetect"></a>
# **CapabilitiesDetect**
> DetectResponse CapabilitiesDetect (DetectRequest detectRequest)

Find entities in text — the model's own labels, with offsets and scores.

The standard `detect` signature over the in-process entity detector. Labels are the model's own (`private_person`, `PER`, `GIVENNAME`…) — the client maps them; the vocabulary is listed by `GET /v1/capabilities`. `budgetMs` is refused (503 `over_budget`) from the provider's own latency record before the model runs, never missed. An engine that is still loading answers 503 `detector_unready`; an empty `entities` on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **detectRequest** | [**DetectRequest**](DetectRequest.md) |  |  |

### Return type

[**DetectResponse**](DetectResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The spans found. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |
| **503** | The detector is not ready (&#x60;detector_unready&#x60;, &#x60;detector_error&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesdictationedit"></a>
# **CapabilitiesDictationEdit**
> DictationEditResponse CapabilitiesDictationEdit (DictationEditRequest dictationEditRequest)

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel's narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: `text` (the usual case), `scratch`, `replace`, `change`, `rename_speaker`, `language`, `transform` (a rewrite request) or `transform_stop`. It never generates text: the words of an edit are the utterance's own. The CLIENT applies the decision with `@chatpanel/events` `dictation-edit.js`, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when `dictationEdit.enabled` is false, and on any failure the answer is `text` — the words written as heard. The npm gateway runs the model; the standalone binary answers `text` with `state: error`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md) |  |  |

### Return type

[**DictationEditResponse**](DictationEditResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The decision, how sure the model was, and the engine&#39;s state. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesdictationeditstatus"></a>
# **CapabilitiesDictationEditStatus**
> DictationEditStatus CapabilitiesDictationEditStatus ()

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine's state (`ready`, `loading`, `downloading`, `error` with its reason, `off` until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**DictationEditStatus**](DictationEditStatus.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The engine&#39;s state. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesembed"></a>
# **CapabilitiesEmbed**
> EmbedResponse CapabilitiesEmbed (EmbedRequest embedRequest)

One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.

The `embed` capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (`Xenova/multilingual-e5-small` by default, 384 dimensions, q8 on the ONNX runtime; `Xenova/all-MiniLM-L6-v2` as the lighter English-only pick) — or by the server `capabilities.embed` names, through its adapter. `input` is a string or up to 256 strings; `kind` says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 `provider_warming` while the model downloads (the first call starts it; a caller is never held), 404 `no_provider` when it is turned off (`capabilities.embed.provider = none`), `budgetMs` refused from the record like every capability. The knowledge base (`/v1/kb`) uses this for its vector lane; it works on words and the graph until the model is on disk. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **embedRequest** | [**EmbedRequest**](EmbedRequest.md) |  |  |

### Return type

[**EmbedResponse**](EmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One embedding per input, in order. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | Turned off (&#x60;no_provider&#x60;), or a &#x60;model&#x60; this gateway does not serve (&#x60;model_not_found&#x60;). |  -  |
| **503** | The model is downloading (&#x60;provider_warming&#x60;, with &#x60;progress&#x60;), the budget cannot be met (&#x60;over_budget&#x60;), or the provider did not answer (&#x60;provider_unavailable&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesforgetkeptaudio"></a>
# **CapabilitiesForgetKeptAudio**
> KeptAudioRemoved CapabilitiesForgetKeptAudio (CapabilitiesForgetKeptAudioRequest capabilitiesForgetKeptAudioRequest)

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to `PUT /v1/history/records` does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (`recording`), and one that could not be removed is counted in `failed` and tried again at the next deletion or sweep. Ask only a gateway whose `GET /v1/stt/kept` says `forgets`. Local only. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md) |  |  |

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was removed. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitieskeptaudio"></a>
# **CapabilitiesKeptAudio**
> KeptAudio CapabilitiesKeptAudio ()

The audio the person chose to keep — how much, and where.

With Settings › Speech \"Keep the audio of recordings and dictations\" on (off unless turned on), a client opens each speech session with `keep: true` and the gateway keeps that session on this computer: `audio.wav` (16 kHz mono), `events.jsonl` (its lines and the voice edits decided on it) and `session.json`, one folder per session under `folder` (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**KeptAudio**](KeptAudio.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What is kept. |  -  |
| **403** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitieslist"></a>
# **CapabilitiesList**
> CapabilitiesDocument CapabilitiesList ()

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (`detect`, `stt`, `tts` today; `decide`, `rerank`, `embed` as they land), each at its standard route, with the models it can serve, the loaded model's own label vocabulary (`detect`), the measured latency record, and the runtime's state. Never loads a model. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**CapabilitiesDocument**](CapabilitiesDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The provider&#39;s capabilities. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="capabilitiesrerank"></a>
# **CapabilitiesRerank**
> RerankResponse CapabilitiesRerank (RerankRequest rerankRequest)

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the `reranker` container started under Settings › Runtime (Text Embeddings Inference with `BAAI/bge-reranker-v2-m3`, loopback-only), or the server `capabilities.rerank` names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 `bad_shape`, never a bad order). `budgetMs` is refused (503 `over_budget`) from the gateway's own latency record before dialling. 404 `no_provider` until a provider is configured; 503 `provider_unavailable` when it does not answer. `GET /v1/capabilities` lists it only while configured. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **rerankRequest** | [**RerankRequest**](RerankRequest.md) |  |  |

### Return type

[**RerankResponse**](RerankResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The documents&#39; indexes, best first. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **404** | No reranker is configured (&#x60;no_provider&#x60;), or the model asked for is not the one served (&#x60;model_not_found&#x60;). |  -  |
| **502** | The provider answered but not in the contract&#39;s shape (&#x60;bad_shape&#x60;) or with an error (&#x60;provider_error&#x60;). |  -  |
| **503** | The provider did not answer (&#x60;provider_unavailable&#x60;) or the budget cannot be met (&#x60;over_budget&#x60;, with &#x60;predictedMs&#x60; and &#x60;budgetMs&#x60;). |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

