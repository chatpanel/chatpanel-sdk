# CapabilitiesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**capabilitiesDecide**](CapabilitiesApi.md#capabilitiesDecide) | **POST** /v1/decide | Typed decisions over a text — a choice, a score or a yes/no, each with a probability. |
| [**capabilitiesDeleteKeptAudio**](CapabilitiesApi.md#capabilitiesDeleteKeptAudio) | **DELETE** /v1/stt/kept | Delete all the kept audio. |
| [**capabilitiesDetect**](CapabilitiesApi.md#capabilitiesDetect) | **POST** /v1/detect | Find entities in text — the model&#39;s own labels, with offsets and scores. |
| [**capabilitiesDictationEdit**](CapabilitiesApi.md#capabilitiesDictationEdit) | **POST** /v1/dictation/edit | What a finished dictation utterance does — words to write, or an edit — decided in milliseconds. |
| [**capabilitiesDictationEditStatus**](CapabilitiesApi.md#capabilitiesDictationEditStatus) | **GET** /v1/dictation/edit | Whether spoken edits work right now — for a settings page to say plainly. |
| [**capabilitiesEmbed**](CapabilitiesApi.md#capabilitiesEmbed) | **POST** /v1/embeddings | One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default. |
| [**capabilitiesForgetKeptAudio**](CapabilitiesApi.md#capabilitiesForgetKeptAudio) | **POST** /v1/stt/kept/forget | Delete the audio kept of these meetings. |
| [**capabilitiesKeptAudio**](CapabilitiesApi.md#capabilitiesKeptAudio) | **GET** /v1/stt/kept | The audio the person chose to keep — how much, and where. |
| [**capabilitiesList**](CapabilitiesApi.md#capabilitiesList) | **GET** /v1/capabilities | What this provider can do — which capabilities, models, measured cost and runtime state. |
| [**capabilitiesRerank**](CapabilitiesApi.md#capabilitiesRerank) | **POST** /v1/rerank | Order documents by relevance to a query — a cross-encoder, no language model. |


<a id="capabilitiesDecide"></a>
# **capabilitiesDecide**
> DecideResponse capabilitiesDecide(decideRequest)

Typed decisions over a text — a choice, a score or a yes/no, each with a probability.

ChatPanel&#39;s &#x60;decide&#x60; signature (docs/capability-endpoints.md §4.2): &#x60;state&#x60; is the text judged, &#x60;questions&#x60; are keyed by identifier — a &#x60;choice&#x60; picks one of its &#x60;options&#x60;, a &#x60;score&#x60; places the state on &#x60;options&#x60; read as an ordered rubric, a &#x60;noul&#x60; is yes/no. Served BY PROXY through the adapter the config names: the &#x60;opendecision&#x60; container started under Settings › Runtime (TypeSafe&#39;s &#x60;/v1/systemone&#x60; shape, loopback-only), or a server &#x60;capabilities.decide&#x60; names (a Jev endpoint with a token, another gateway). &#x60;calibrated&#x60; in the response says whether &#x60;p&#x60; may be read as a probability — an NLI concentration (OpenDecision) is not one. Errors as &#x60;/v1/rerank&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val decideRequest : DecideRequest =  // DecideRequest | 
try {
    val result : DecideResponse = apiInstance.capabilitiesDecide(decideRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesDecide")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesDecide")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **decideRequest** | [**DecideRequest**](DecideRequest.md)|  | |

### Return type

[**DecideResponse**](DecideResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="capabilitiesDeleteKeptAudio"></a>
# **capabilitiesDeleteKeptAudio**
> CapabilitiesDeleteKeptAudio200Response capabilitiesDeleteKeptAudio()

Delete all the kept audio.

Removes every kept session&#39;s folder. A session still being recorded is not cut: it is counted in &#x60;skipped&#x60; and kept until it ends. Local only. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
try {
    val result : CapabilitiesDeleteKeptAudio200Response = apiInstance.capabilitiesDeleteKeptAudio()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesDeleteKeptAudio")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesDeleteKeptAudio")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CapabilitiesDeleteKeptAudio200Response**](CapabilitiesDeleteKeptAudio200Response.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="capabilitiesDetect"></a>
# **capabilitiesDetect**
> DetectResponse capabilitiesDetect(detectRequest)

Find entities in text — the model&#39;s own labels, with offsets and scores.

The standard &#x60;detect&#x60; signature over the in-process entity detector. Labels are the model&#39;s own (&#x60;private_person&#x60;, &#x60;PER&#x60;, &#x60;GIVENNAME&#x60;…) — the client maps them; the vocabulary is listed by &#x60;GET /v1/capabilities&#x60;. &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the provider&#39;s own latency record before the model runs, never missed. An engine that is still loading answers 503 &#x60;detector_unready&#x60;; an empty &#x60;entities&#x60; on 200 means the model found nothing. Raw text reaches the model here and nowhere else — this route is loopback-only like the rest of the gateway. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val detectRequest : DetectRequest =  // DetectRequest | 
try {
    val result : DetectResponse = apiInstance.capabilitiesDetect(detectRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesDetect")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesDetect")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **detectRequest** | [**DetectRequest**](DetectRequest.md)|  | |

### Return type

[**DetectResponse**](DetectResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="capabilitiesDictationEdit"></a>
# **capabilitiesDictationEdit**
> DictationEditResponse capabilitiesDictationEdit(dictationEditRequest)

What a finished dictation utterance does — words to write, or an edit — decided in milliseconds.

ChatPanel&#39;s narrow model (ChatPanel/dictation-edit-mmbert-small on Hugging Face, MIT) reads one finished utterance with the end of what was written and classifies it: &#x60;text&#x60; (the usual case), &#x60;scratch&#x60;, &#x60;replace&#x60;, &#x60;change&#x60;, &#x60;rename_speaker&#x60;, &#x60;language&#x60;, &#x60;transform&#x60; (a rewrite request) or &#x60;transform_stop&#x60;. It never generates text: the words of an edit are the utterance&#39;s own. The CLIENT applies the decision with &#x60;@chatpanel/events&#x60; &#x60;dictation-edit.js&#x60;, whose rules keep what was heard (nothing removed by voice in a room or a meeting, a large removal asks first, the original kept for Undo). The first request starts the engine (a one-time download); until it is ready, when &#x60;dictationEdit.enabled&#x60; is false, and on any failure the answer is &#x60;text&#x60; — the words written as heard. The npm gateway runs the model; the standalone binary answers &#x60;text&#x60; with &#x60;state: error&#x60;. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val dictationEditRequest : DictationEditRequest =  // DictationEditRequest | 
try {
    val result : DictationEditResponse = apiInstance.capabilitiesDictationEdit(dictationEditRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesDictationEdit")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesDictationEdit")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **dictationEditRequest** | [**DictationEditRequest**](DictationEditRequest.md)|  | |

### Return type

[**DictationEditResponse**](DictationEditResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="capabilitiesDictationEditStatus"></a>
# **capabilitiesDictationEditStatus**
> DictationEditStatus capabilitiesDictationEditStatus()

Whether spoken edits work right now — for a settings page to say plainly.

The edit engine&#39;s state (&#x60;ready&#x60;, &#x60;loading&#x60;, &#x60;downloading&#x60;, &#x60;error&#x60; with its reason, &#x60;off&#x60; until first use), its model, whether the model is on disk, and whether the gateway has the feature enabled. Read-only: it never starts the engine or downloads anything. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
try {
    val result : DictationEditStatus = apiInstance.capabilitiesDictationEditStatus()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesDictationEditStatus")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesDictationEditStatus")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**DictationEditStatus**](DictationEditStatus.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="capabilitiesEmbed"></a>
# **capabilitiesEmbed**
> EmbedResponse capabilitiesEmbed(embedRequest)

One unit vector per input — OpenAI-shaped embeddings, in the gateway&#39;s own process by default.

The &#x60;embed&#x60; capability (docs/capability-endpoints.md C4), served since 0.101.0 by the in-process embedder (&#x60;Xenova/multilingual-e5-small&#x60; by default, 384 dimensions, q8 on the ONNX runtime; &#x60;Xenova/all-MiniLM-L6-v2&#x60; as the lighter English-only pick) — or by the server &#x60;capabilities.embed&#x60; names, through its adapter. &#x60;input&#x60; is a string or up to 256 strings; &#x60;kind&#x60; says whether they are queries or passages (E5 prefixes each). The vectors are unit length, so cosine is a dot product. 503 &#x60;provider_warming&#x60; while the model downloads (the first call starts it; a caller is never held), 404 &#x60;no_provider&#x60; when it is turned off (&#x60;capabilities.embed.provider &#x3D; none&#x60;), &#x60;budgetMs&#x60; refused from the record like every capability. The knowledge base (&#x60;/v1/kb&#x60;) uses this for its vector lane; it works on words and the graph until the model is on disk. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val embedRequest : EmbedRequest =  // EmbedRequest | 
try {
    val result : EmbedResponse = apiInstance.capabilitiesEmbed(embedRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesEmbed")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesEmbed")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **embedRequest** | [**EmbedRequest**](EmbedRequest.md)|  | |

### Return type

[**EmbedResponse**](EmbedResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="capabilitiesForgetKeptAudio"></a>
# **capabilitiesForgetKeptAudio**
> KeptAudioRemoved capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest)

Delete the audio kept of these meetings.

Deleting a meeting deletes the audio kept of it: a tombstone sent to &#x60;PUT /v1/history/records&#x60; does it by itself. This is for a client whose records are not synced here. Only sessions kept for the meetings named go; one still recording goes when it ends (&#x60;recording&#x60;), and one that could not be removed is counted in &#x60;failed&#x60; and tried again at the next deletion or sweep. Ask only a gateway whose &#x60;GET /v1/stt/kept&#x60; says &#x60;forgets&#x60;. Local only. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val capabilitiesForgetKeptAudioRequest : CapabilitiesForgetKeptAudioRequest =  // CapabilitiesForgetKeptAudioRequest | 
try {
    val result : KeptAudioRemoved = apiInstance.capabilitiesForgetKeptAudio(capabilitiesForgetKeptAudioRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesForgetKeptAudio")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesForgetKeptAudio")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **capabilitiesForgetKeptAudioRequest** | [**CapabilitiesForgetKeptAudioRequest**](CapabilitiesForgetKeptAudioRequest.md)|  | |

### Return type

[**KeptAudioRemoved**](KeptAudioRemoved.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

<a id="capabilitiesKeptAudio"></a>
# **capabilitiesKeptAudio**
> KeptAudio capabilitiesKeptAudio()

The audio the person chose to keep — how much, and where.

With Settings › Speech \&quot;Keep the audio of recordings and dictations\&quot; on (off unless turned on), a client opens each speech session with &#x60;keep: true&#x60; and the gateway keeps that session on this computer: &#x60;audio.wav&#x60; (16 kHz mono), &#x60;events.jsonl&#x60; (its lines and the voice edits decided on it) and &#x60;session.json&#x60;, one folder per session under &#x60;folder&#x60; (0700, files 0600; never in a backup or a sync, never sent anywhere). Counts, sizes and paths — never the audio or the words. Local only: it describes files on this computer. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
try {
    val result : KeptAudio = apiInstance.capabilitiesKeptAudio()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesKeptAudio")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesKeptAudio")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**KeptAudio**](KeptAudio.md)

### Authorization


Configure tokenHeader:
    ApiClient.apiKey["X-ChatPanel-Token"] = ""
    ApiClient.apiKeyPrefix["X-ChatPanel-Token"] = ""
Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="capabilitiesList"></a>
# **capabilitiesList**
> CapabilitiesDocument capabilitiesList()

What this provider can do — which capabilities, models, measured cost and runtime state.

The discovery document a client chooses a provider from: one entry per capability (&#x60;detect&#x60;, &#x60;stt&#x60;, &#x60;tts&#x60; today; &#x60;decide&#x60;, &#x60;rerank&#x60;, &#x60;embed&#x60; as they land), each at its standard route, with the models it can serve, the loaded model&#39;s own label vocabulary (&#x60;detect&#x60;), the measured latency record, and the runtime&#39;s state. Never loads a model. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
try {
    val result : CapabilitiesDocument = apiInstance.capabilitiesList()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesList")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesList")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**CapabilitiesDocument**](CapabilitiesDocument.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

<a id="capabilitiesRerank"></a>
# **capabilitiesRerank**
> RerankResponse capabilitiesRerank(rerankRequest)

Order documents by relevance to a query — a cross-encoder, no language model.

The Cohere / Jina rerank shape, served BY PROXY: the gateway forwards to the reranker it is pointed at — the &#x60;reranker&#x60; container started under Settings › Runtime (Text Embeddings Inference with &#x60;BAAI/bge-reranker-v2-m3&#x60;, loopback-only), or the server &#x60;capabilities.rerank&#x60; names — through the adapter that speaks its wire, and validates the answer against the contract before it leaves (a wrong shape is 502 &#x60;bad_shape&#x60;, never a bad order). &#x60;budgetMs&#x60; is refused (503 &#x60;over_budget&#x60;) from the gateway&#39;s own latency record before dialling. 404 &#x60;no_provider&#x60; until a provider is configured; 503 &#x60;provider_unavailable&#x60; when it does not answer. &#x60;GET /v1/capabilities&#x60; lists it only while configured. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = CapabilitiesApi()
val rerankRequest : RerankRequest =  // RerankRequest | 
try {
    val result : RerankResponse = apiInstance.capabilitiesRerank(rerankRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling CapabilitiesApi#capabilitiesRerank")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling CapabilitiesApi#capabilitiesRerank")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **rerankRequest** | [**RerankRequest**](RerankRequest.md)|  | |

### Return type

[**RerankResponse**](RerankResponse.md)

### Authorization


Configure gatewayToken statically:
```kotlin
ApiClient.accessToken = ""
```
Configure gatewayToken dynamically:
```kotlin
apiInstance.accessTokenProvider = { "" }
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

