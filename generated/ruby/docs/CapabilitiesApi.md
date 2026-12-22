# ChatPanel::CapabilitiesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**capabilities_decide**](CapabilitiesApi.md#capabilities_decide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**capabilities_delete_kept_audio**](CapabilitiesApi.md#capabilities_delete_kept_audio) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**capabilities_detect**](CapabilitiesApi.md#capabilities_detect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**capabilities_dictation_edit**](CapabilitiesApi.md#capabilities_dictation_edit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**capabilities_dictation_edit_status**](CapabilitiesApi.md#capabilities_dictation_edit_status) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**capabilities_embed**](CapabilitiesApi.md#capabilities_embed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**capabilities_forget_kept_audio**](CapabilitiesApi.md#capabilities_forget_kept_audio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**capabilities_kept_audio**](CapabilitiesApi.md#capabilities_kept_audio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**capabilities_list**](CapabilitiesApi.md#capabilities_list) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**capabilities_rerank**](CapabilitiesApi.md#capabilities_rerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |


## capabilities_decide

> <DecideResponse> capabilities_decide(decide_request)

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel's `decide` signature (docs/capability-endpoints.md §4.2): `state` is the text judged, `questions` are keyed by identifier — a `choice` picks one of its `options`, a `score` places the state on `options` read as an ordered rubric, a `noul` is yes/no. Served BY PROXY through the adapter the config names: the `opendecision` container started under Settings › Runtime (TypeSafe's `/v1/systemone` shape, loopback-only), or a server `capabilities.decide` names (a Jev endpoint with a token, another gateway). `calibrated` in the response says whether `p` may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as `/v1/rerank`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
decide_request = ChatPanel::DecideRequest.new({state: 'state_example', questions: { key: ChatPanel::DecideQuestion.new({type: 'choice', instructions: 'instructions_example'})}}) # DecideRequest | 

begin
  # Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
  result = api_instance.capabilities_decide(decide_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_decide: #{e}"
end
```

#### Using the capabilities_decide_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DecideResponse>, Integer, Hash)> capabilities_decide_with_http_info(decide_request)

```ruby
begin
  # Typed decisions over a text — a choice, a score or a yes/no, each with a probability.
  data, status_code, headers = api_instance.capabilities_decide_with_http_info(decide_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DecideResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_decide_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **decide_request** | [**DecideRequest**](DecideRequest.md) |  |  |

### Return type

[**DecideResponse**](DecideResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## capabilities_delete_kept_audio

> <CapabilitiesDeleteKeptAudio200Response> capabilities_delete_kept_audio

Delete all the kept audio.

Removes every kept session's folder. A session still being recorded is not cut: it is counted in `skipped` and kept until it ends. Local only. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new

begin
  # Delete all the kept audio.
  result = api_instance.capabilities_delete_kept_audio
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_delete_kept_audio: #{e}"
end
```

#### Using the capabilities_delete_kept_audio_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CapabilitiesDeleteKeptAudio200Response>, Integer, Hash)> capabilities_delete_kept_audio_with_http_info

```ruby
begin
  # Delete all the kept audio.
  data, status_code, headers = api_instance.capabilities_delete_kept_audio_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CapabilitiesDeleteKeptAudio200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_delete_kept_audio_with_http_info: #{e}"
end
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


## capabilities_detect

> <DetectResponse> capabilities_detect(detect_request)

Find entities in text — the model's own labels, with offsets and scores.

The standard `detect` signature over the in-process entity detector. Labels are the model's own (`private_person`, `PER`, `GIVENNAME`…) — the client maps them; the vocabulary is listed by `GET /v1/capabilities`. `budgetMs` is refused (503 `over_budget`) from the provider's own latency record before the model runs, never missed. An engine that is still loading answers 503 `detector_unready`; an empty `entities` on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
detect_request = ChatPanel::DetectRequest.new({text: 'text_example'}) # DetectRequest | 

begin
  # Find entities in text — the model's own labels, with offsets and scores.
  result = api_instance.capabilities_detect(detect_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_detect: #{e}"
end
```

#### Using the capabilities_detect_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DetectResponse>, Integer, Hash)> capabilities_detect_with_http_info(detect_request)

```ruby
begin
  # Find entities in text — the model's own labels, with offsets and scores.
  data, status_code, headers = api_instance.capabilities_detect_with_http_info(detect_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DetectResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_detect_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **detect_request** | [**DetectRequest**](DetectRequest.md) |  |  |

### Return type

[**DetectResponse**](DetectResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## capabilities_dictation_edit

> <DictationEditResponse> capabilities_dictation_edit(dictation_edit_request)

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel's narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: `text` (the usual case), `scratch`, `replace`, `change`, `rename_speaker`, `language`, `transform` (a rewrite request) or `transform_stop`. It never generates text: the words of an edit are the utterance's own. The CLIENT applies the decision with `@chatpanel/events` `dictation-edit.js`, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when `dictationEdit.enabled` is false, and on any failure the answer is `text` — the words written as heard. The npm gateway runs the model; the standalone binary answers `text` with `state: error`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
dictation_edit_request = ChatPanel::DictationEditRequest.new({utterance: 'utterance_example'}) # DictationEditRequest | 

begin
  # What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
  result = api_instance.capabilities_dictation_edit(dictation_edit_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_dictation_edit: #{e}"
end
```

#### Using the capabilities_dictation_edit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DictationEditResponse>, Integer, Hash)> capabilities_dictation_edit_with_http_info(dictation_edit_request)

```ruby
begin
  # What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.
  data, status_code, headers = api_instance.capabilities_dictation_edit_with_http_info(dictation_edit_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DictationEditResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_dictation_edit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **dictation_edit_request** | [**DictationEditRequest**](DictationEditRequest.md) |  |  |

### Return type

[**DictationEditResponse**](DictationEditResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## capabilities_dictation_edit_status

> <DictationEditStatus> capabilities_dictation_edit_status

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine's state (`ready`, `loading`, `downloading`, `error` with its reason, `off` until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new

begin
  # Whether spoken edits work right now — for a settings page to say plainly.
  result = api_instance.capabilities_dictation_edit_status
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_dictation_edit_status: #{e}"
end
```

#### Using the capabilities_dictation_edit_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DictationEditStatus>, Integer, Hash)> capabilities_dictation_edit_status_with_http_info

```ruby
begin
  # Whether spoken edits work right now — for a settings page to say plainly.
  data, status_code, headers = api_instance.capabilities_dictation_edit_status_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DictationEditStatus>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_dictation_edit_status_with_http_info: #{e}"
end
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


## capabilities_embed

> <EmbedResponse> capabilities_embed(embed_request)

One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.

The `embed` capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (`Xenova/multilingual-e5-small` by default, 384 dimensions, q8 on the ONNX runtime; `Xenova/all-MiniLM-L6-v2` as the lighter English-only pick) — or by the server `capabilities.embed` names, through its adapter. `input` is a string or up to 256 strings; `kind` says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 `provider_warming` while the model downloads (the first call starts it; a caller is never held), 404 `no_provider` when it is turned off (`capabilities.embed.provider = none`), `budgetMs` refused from the record like every capability. The knowledge base (`/v1/kb`) uses this for its vector lane; it works on words and the graph until the model is on disk. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
embed_request = ChatPanel::EmbedRequest.new({input: nil}) # EmbedRequest | 

begin
  # One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.
  result = api_instance.capabilities_embed(embed_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_embed: #{e}"
end
```

#### Using the capabilities_embed_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<EmbedResponse>, Integer, Hash)> capabilities_embed_with_http_info(embed_request)

```ruby
begin
  # One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.
  data, status_code, headers = api_instance.capabilities_embed_with_http_info(embed_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <EmbedResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_embed_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **embed_request** | [**EmbedRequest**](EmbedRequest.md) |  |  |

### Return type

[**EmbedResponse**](EmbedResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## capabilities_forget_kept_audio

> <KeptAudioRemoved> capabilities_forget_kept_audio(capabilities_forget_kept_audio_request)

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to `PUT /v1/history/records` does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (`recording`), and one that could not be removed is counted in `failed` and tried again at the next deletion or sweep. Ask only a gateway whose `GET /v1/stt/kept` says `forgets`. Local only. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
capabilities_forget_kept_audio_request = ChatPanel::CapabilitiesForgetKeptAudioRequest.new({records: ['records_example']}) # CapabilitiesForgetKeptAudioRequest | 

begin
  # Delete the audio kept of these meetings.
  result = api_instance.capabilities_forget_kept_audio(capabilities_forget_kept_audio_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_forget_kept_audio: #{e}"
end
```

#### Using the capabilities_forget_kept_audio_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeptAudioRemoved>, Integer, Hash)> capabilities_forget_kept_audio_with_http_info(capabilities_forget_kept_audio_request)

```ruby
begin
  # Delete the audio kept of these meetings.
  data, status_code, headers = api_instance.capabilities_forget_kept_audio_with_http_info(capabilities_forget_kept_audio_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeptAudioRemoved>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_forget_kept_audio_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **capabilities_forget_kept_audio_request** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md) |  |  |

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## capabilities_kept_audio

> <KeptAudio> capabilities_kept_audio

The audio the person chose to keep — how much, and where.

With Settings › Speech \"Keep the audio of recordings and dictations\" on (off unless turned on), a client opens each speech session with `keep: true` and the gateway keeps that session on this computer: `audio.wav` (16 kHz mono), `events.jsonl` (its lines and the voice edits decided on it) and `session.json`, one folder per session under `folder` (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure API key authorization: tokenHeader
  config.api_key['X-ChatPanel-Token'] = 'YOUR API KEY'
  # Uncomment the following line to set a prefix for the API key, e.g. 'Bearer' (defaults to nil)
  # config.api_key_prefix['X-ChatPanel-Token'] = 'Bearer'

  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new

begin
  # The audio the person chose to keep — how much, and where.
  result = api_instance.capabilities_kept_audio
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_kept_audio: #{e}"
end
```

#### Using the capabilities_kept_audio_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<KeptAudio>, Integer, Hash)> capabilities_kept_audio_with_http_info

```ruby
begin
  # The audio the person chose to keep — how much, and where.
  data, status_code, headers = api_instance.capabilities_kept_audio_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <KeptAudio>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_kept_audio_with_http_info: #{e}"
end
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


## capabilities_list

> <CapabilitiesDocument> capabilities_list

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (`detect`, `stt`, `tts` today; `decide`, `rerank`, `embed` as they land), each at its standard route, with the models it can serve, the loaded model's own label vocabulary (`detect`), the measured latency record, and the runtime's state. Never loads a model. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new

begin
  # What this provider can do — which capabilities, models, measured cost and runtime state.
  result = api_instance.capabilities_list
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_list: #{e}"
end
```

#### Using the capabilities_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CapabilitiesDocument>, Integer, Hash)> capabilities_list_with_http_info

```ruby
begin
  # What this provider can do — which capabilities, models, measured cost and runtime state.
  data, status_code, headers = api_instance.capabilities_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CapabilitiesDocument>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_list_with_http_info: #{e}"
end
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


## capabilities_rerank

> <RerankResponse> capabilities_rerank(rerank_request)

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the `reranker` container started under Settings › Runtime (Text Embeddings Inference with `BAAI/bge-reranker-v2-m3`, loopback-only), or the server `capabilities.rerank` names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 `bad_shape`, never a bad order). `budgetMs` is refused (503 `over_budget`) from the gateway's own latency record before dialling. 404 `no_provider` until a provider is configured; 503 `provider_unavailable` when it does not answer. `GET /v1/capabilities` lists it only while configured. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::CapabilitiesApi.new
rerank_request = ChatPanel::RerankRequest.new({query: 'query_example', documents: ['documents_example']}) # RerankRequest | 

begin
  # Order documents by relevance to a query — a cross-encoder, no language model.
  result = api_instance.capabilities_rerank(rerank_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_rerank: #{e}"
end
```

#### Using the capabilities_rerank_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RerankResponse>, Integer, Hash)> capabilities_rerank_with_http_info(rerank_request)

```ruby
begin
  # Order documents by relevance to a query — a cross-encoder, no language model.
  data, status_code, headers = api_instance.capabilities_rerank_with_http_info(rerank_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RerankResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling CapabilitiesApi->capabilities_rerank_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rerank_request** | [**RerankRequest**](RerankRequest.md) |  |  |

### Return type

[**RerankResponse**](RerankResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

