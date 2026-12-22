# ChatPanelSdk\CapabilitiesApi

The small non-generative models this gateway provides — discovery, and one standard signature per capability (docs/capability-endpoints.md).

All URIs are relative to http://127.0.0.1:4320, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**capabilitiesDecide()**](CapabilitiesApi.md#capabilitiesDecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**capabilitiesDeleteKeptAudio()**](CapabilitiesApi.md#capabilitiesDeleteKeptAudio) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**capabilitiesDetect()**](CapabilitiesApi.md#capabilitiesDetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**capabilitiesDictationEdit()**](CapabilitiesApi.md#capabilitiesDictationEdit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**capabilitiesDictationEditStatus()**](CapabilitiesApi.md#capabilitiesDictationEditStatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**capabilitiesEmbed()**](CapabilitiesApi.md#capabilitiesEmbed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**capabilitiesForgetKeptAudio()**](CapabilitiesApi.md#capabilitiesForgetKeptAudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**capabilitiesKeptAudio()**](CapabilitiesApi.md#capabilitiesKeptAudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**capabilitiesList()**](CapabilitiesApi.md#capabilitiesList) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**capabilitiesRerank()**](CapabilitiesApi.md#capabilitiesRerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |


## `capabilitiesDecide()`

```php
capabilitiesDecide($decide_request): \ChatPanelSdk\Model\DecideResponse
```

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel's `decide` signature (docs/capability-endpoints.md §4.2): `state` is the text judged, `questions` are keyed by identifier — a `choice` picks one of its `options`, a `score` places the state on `options` read as an ordered rubric, a `noul` is yes/no. Served BY PROXY through the adapter the config names: the `opendecision` container started under Settings › Runtime (TypeSafe's `/v1/systemone` shape, loopback-only), or a server `capabilities.decide` names (a Jev endpoint with a token, another gateway). `calibrated` in the response says whether `p` may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as `/v1/rerank`.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$decide_request = new \ChatPanelSdk\Model\DecideRequest(); // \ChatPanelSdk\Model\DecideRequest

try {
    $result = $apiInstance->capabilitiesDecide($decide_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesDecide: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **decide_request** | [**\ChatPanelSdk\Model\DecideRequest**](../Model/DecideRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\DecideResponse**](../Model/DecideResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesDeleteKeptAudio()`

```php
capabilitiesDeleteKeptAudio(): \ChatPanelSdk\Model\CapabilitiesDeleteKeptAudio200Response
```

Delete all the kept audio.

Removes every kept session's folder. A session still being recorded is not cut: it is counted in `skipped` and kept until it ends. Local only.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->capabilitiesDeleteKeptAudio();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesDeleteKeptAudio: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\CapabilitiesDeleteKeptAudio200Response**](../Model/CapabilitiesDeleteKeptAudio200Response.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesDetect()`

```php
capabilitiesDetect($detect_request): \ChatPanelSdk\Model\DetectResponse
```

Find entities in text — the model's own labels, with offsets and scores.

The standard `detect` signature over the in-process entity detector. Labels are the model's own (`private_person`, `PER`, `GIVENNAME`…) — the client maps them; the vocabulary is listed by `GET /v1/capabilities`. `budgetMs` is refused (503 `over_budget`) from the provider's own latency record before the model runs, never missed. An engine that is still loading answers 503 `detector_unready`; an empty `entities` on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$detect_request = new \ChatPanelSdk\Model\DetectRequest(); // \ChatPanelSdk\Model\DetectRequest

try {
    $result = $apiInstance->capabilitiesDetect($detect_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesDetect: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **detect_request** | [**\ChatPanelSdk\Model\DetectRequest**](../Model/DetectRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\DetectResponse**](../Model/DetectResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesDictationEdit()`

```php
capabilitiesDictationEdit($dictation_edit_request): \ChatPanelSdk\Model\DictationEditResponse
```

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel's narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: `text` (the usual case), `scratch`, `replace`, `change`, `rename_speaker`, `language`, `transform` (a rewrite request) or `transform_stop`. It never generates text: the words of an edit are the utterance's own. The CLIENT applies the decision with `@chatpanel/events` `dictation-edit.js`, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when `dictationEdit.enabled` is false, and on any failure the answer is `text` — the words written as heard. The npm gateway runs the model; the standalone binary answers `text` with `state: error`.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$dictation_edit_request = new \ChatPanelSdk\Model\DictationEditRequest(); // \ChatPanelSdk\Model\DictationEditRequest

try {
    $result = $apiInstance->capabilitiesDictationEdit($dictation_edit_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesDictationEdit: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **dictation_edit_request** | [**\ChatPanelSdk\Model\DictationEditRequest**](../Model/DictationEditRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\DictationEditResponse**](../Model/DictationEditResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesDictationEditStatus()`

```php
capabilitiesDictationEditStatus(): \ChatPanelSdk\Model\DictationEditStatus
```

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine's state (`ready`, `loading`, `downloading`, `error` with its reason, `off` until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->capabilitiesDictationEditStatus();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesDictationEditStatus: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\DictationEditStatus**](../Model/DictationEditStatus.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesEmbed()`

```php
capabilitiesEmbed($embed_request): \ChatPanelSdk\Model\EmbedResponse
```

One unit vector per input — OpenAI-shaped embeddings, in the gateway's own process by default.

The `embed` capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (`Xenova/multilingual-e5-small` by default, 384 dimensions, q8 on the ONNX runtime; `Xenova/all-MiniLM-L6-v2` as the lighter English-only pick) — or by the server `capabilities.embed` names, through its adapter. `input` is a string or up to 256 strings; `kind` says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 `provider_warming` while the model downloads (the first call starts it; a caller is never held), 404 `no_provider` when it is turned off (`capabilities.embed.provider = none`), `budgetMs` refused from the record like every capability. The knowledge base (`/v1/kb`) uses this for its vector lane; it works on words and the graph until the model is on disk.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$embed_request = new \ChatPanelSdk\Model\EmbedRequest(); // \ChatPanelSdk\Model\EmbedRequest

try {
    $result = $apiInstance->capabilitiesEmbed($embed_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesEmbed: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **embed_request** | [**\ChatPanelSdk\Model\EmbedRequest**](../Model/EmbedRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\EmbedResponse**](../Model/EmbedResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesForgetKeptAudio()`

```php
capabilitiesForgetKeptAudio($capabilities_forget_kept_audio_request): \ChatPanelSdk\Model\KeptAudioRemoved
```

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to `PUT /v1/history/records` does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (`recording`), and one that could not be removed is counted in `failed` and tried again at the next deletion or sweep. Ask only a gateway whose `GET /v1/stt/kept` says `forgets`. Local only.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$capabilities_forget_kept_audio_request = new \ChatPanelSdk\Model\CapabilitiesForgetKeptAudioRequest(); // \ChatPanelSdk\Model\CapabilitiesForgetKeptAudioRequest

try {
    $result = $apiInstance->capabilitiesForgetKeptAudio($capabilities_forget_kept_audio_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesForgetKeptAudio: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **capabilities_forget_kept_audio_request** | [**\ChatPanelSdk\Model\CapabilitiesForgetKeptAudioRequest**](../Model/CapabilitiesForgetKeptAudioRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\KeptAudioRemoved**](../Model/KeptAudioRemoved.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesKeptAudio()`

```php
capabilitiesKeptAudio(): \ChatPanelSdk\Model\KeptAudio
```

The audio the person chose to keep — how much, and where.

With Settings › Speech \"Keep the audio of recordings and dictations\" on (off unless turned on), a client opens each speech session with `keep: true` and the gateway keeps that session on this computer: `audio.wav` (16 kHz mono), `events.jsonl` (its lines and the voice edits decided on it) and `session.json`, one folder per session under `folder` (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure API key authorization: tokenHeader
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKey('X-ChatPanel-Token', 'YOUR_API_KEY');
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
// $config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setApiKeyPrefix('X-ChatPanel-Token', 'Bearer');

// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->capabilitiesKeptAudio();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesKeptAudio: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\KeptAudio**](../Model/KeptAudio.md)

### Authorization

[tokenHeader](../../README.md#tokenHeader), [gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesList()`

```php
capabilitiesList(): \ChatPanelSdk\Model\CapabilitiesDocument
```

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (`detect`, `stt`, `tts` today; `decide`, `rerank`, `embed` as they land), each at its standard route, with the models it can serve, the loaded model's own label vocabulary (`detect`), the measured latency record, and the runtime's state. Never loads a model.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);

try {
    $result = $apiInstance->capabilitiesList();
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesList: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**\ChatPanelSdk\Model\CapabilitiesDocument**](../Model/CapabilitiesDocument.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `capabilitiesRerank()`

```php
capabilitiesRerank($rerank_request): \ChatPanelSdk\Model\RerankResponse
```

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the `reranker` container started under Settings › Runtime (Text Embeddings Inference with `BAAI/bge-reranker-v2-m3`, loopback-only), or the server `capabilities.rerank` names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 `bad_shape`, never a bad order). `budgetMs` is refused (503 `over_budget`) from the gateway's own latency record before dialling. 404 `no_provider` until a provider is configured; 503 `provider_unavailable` when it does not answer. `GET /v1/capabilities` lists it only while configured.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure Bearer authorization: gatewayToken
$config = ChatPanelSdk\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new ChatPanelSdk\Api\CapabilitiesApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$rerank_request = new \ChatPanelSdk\Model\RerankRequest(); // \ChatPanelSdk\Model\RerankRequest

try {
    $result = $apiInstance->capabilitiesRerank($rerank_request);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling CapabilitiesApi->capabilitiesRerank: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **rerank_request** | [**\ChatPanelSdk\Model\RerankRequest**](../Model/RerankRequest.md)|  | |

### Return type

[**\ChatPanelSdk\Model\RerankResponse**](../Model/RerankResponse.md)

### Authorization

[gatewayToken](../../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
