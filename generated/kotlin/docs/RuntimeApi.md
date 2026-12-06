# RuntimeApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**runtimeAddPlugin**](RuntimeApi.md#runtimeAddPlugin) | **POST** /v1/runtime/plugins | Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine&#39;s owner only. |
| [**runtimeEngine**](RuntimeApi.md#runtimeEngine) | **POST** /v1/runtime/engines/{name} | Start the container engine (Podman — creates and starts its machine where one is needed). |
| [**runtimePlan**](RuntimeApi.md#runtimePlan) | **GET** /v1/runtime/plan | Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free. |
| [**runtimePlugins**](RuntimeApi.md#runtimePlugins) | **GET** /v1/runtime/plugins | Every engine — a brought one&#39;s manifest, a built-in&#39;s summary — and the manifests refused, with their reasons. |
| [**runtimeRecipe**](RuntimeApi.md#runtimeRecipe) | **GET** /v1/runtime/recipe | What a GGUF repo runs as on this machine, before anything is downloaded. |
| [**runtimeRemovePlugin**](RuntimeApi.md#runtimeRemovePlugin) | **DELETE** /v1/runtime/plugins/{id} | Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced. |
| [**runtimeService**](RuntimeApi.md#runtimeService) | **POST** /v1/runtime/services/{id} | Start or stop a catalogue service, or pick a capability container&#39;s model — each runs loopback-only and the gateway points at it. |
| [**runtimeStatus**](RuntimeApi.md#runtimeStatus) | **GET** /v1/runtime | The runtime — the process sandbox, what is running now, the container engine, the services. |


<a id="runtimeAddPlugin"></a>
# **runtimeAddPlugin**
> RuntimePlugins runtimeAddPlugin(runtimeAddPluginRequest)

Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine&#39;s owner only.

A local manifest names a program to run, so only the gateway&#39;s own credential may add one — never an agent, an issued key or a linked phone. Its install command is shown to the person, never run.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val runtimeAddPluginRequest : RuntimeAddPluginRequest =  // RuntimeAddPluginRequest | 
try {
    val result : RuntimePlugins = apiInstance.runtimeAddPlugin(runtimeAddPluginRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeAddPlugin")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeAddPlugin")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **runtimeAddPluginRequest** | [**RuntimeAddPluginRequest**](RuntimeAddPluginRequest.md)|  | |

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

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

<a id="runtimeEngine"></a>
# **runtimeEngine**
> RuntimeActionResult runtimeEngine(name, runtimeEngineRequest)

Start the container engine (Podman — creates and starts its machine where one is needed).

&#x60;{ action: &#39;start&#39; }&#x60;. Podman on macOS and Windows runs containers in a machine: made on first start (&#x60;podman machine init&#x60;), then started. Linux Podman is rootless and needs nothing. Docker is not started by the gateway — the response says so. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val name : kotlin.String = name_example // kotlin.String | 
val runtimeEngineRequest : RuntimeEngineRequest =  // RuntimeEngineRequest | 
try {
    val result : RuntimeActionResult = apiInstance.runtimeEngine(name, runtimeEngineRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeEngine")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeEngine")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **name** | **kotlin.String**|  | [enum: podman, docker] |
| **runtimeEngineRequest** | [**RuntimeEngineRequest**](RuntimeEngineRequest.md)|  | [optional] |

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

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

<a id="runtimePlan"></a>
# **runtimePlan**
> RuntimePlan runtimePlan(service, model, ctx, needMb)

Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.

Checked against what Heatwatch (an optional macOS tool on &#x60;127.0.0.1:7878&#x60;) says is reclaimable NOW, with the apps to close when it is short — or, without Heatwatch, against the machine&#39;s total memory, and &#x60;source&#x60; says which (&#x60;heatwatch&#x60; | &#x60;total-memory&#x60;). The KV cache is counted from the model&#39;s &#x60;config.json&#x60; when it is in the gateway&#39;s model cache (&#x60;contextCounted&#x60; says whether it was). A model the catalogue does not list needs &#x60;need_mb&#x60;. A native service&#39;s start makes the same check and refuses a model that does not fit what is free, unless the start says &#x60;force: true&#x60;. &#x60;runtime.heatwatch: false&#x60; stops the gateway asking Heatwatch. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val service : kotlin.String = service_example // kotlin.String | 
val model : kotlin.String = model_example // kotlin.String | A catalogue id or a Hugging Face owner/name; the service's current model when absent.
val ctx : kotlin.Int = 56 // kotlin.Int | The context in tokens; the service's own window when absent.
val needMb : kotlin.Int = 56 // kotlin.Int | The model's peak memory while serving, for a model the catalogue does not list.
try {
    val result : RuntimePlan = apiInstance.runtimePlan(service, model, ctx, needMb)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimePlan")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimePlan")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **service** | **kotlin.String**|  | [optional] [default to &quot;mlx&quot;] |
| **model** | **kotlin.String**| A catalogue id or a Hugging Face owner/name; the service&#39;s current model when absent. | [optional] |
| **ctx** | **kotlin.Int**| The context in tokens; the service&#39;s own window when absent. | [optional] |
| **needMb** | **kotlin.Int**| The model&#39;s peak memory while serving, for a model the catalogue does not list. | [optional] |

### Return type

[**RuntimePlan**](RuntimePlan.md)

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

<a id="runtimePlugins"></a>
# **runtimePlugins**
> RuntimePlugins runtimePlugins()

Every engine — a brought one&#39;s manifest, a built-in&#39;s summary — and the manifests refused, with their reasons.

Engines brought as manifests (events engine-manifest.js; hub docs/runtime-plugins.md) are listed beside the built-in ones. A manifest that does not validate is never half-loaded; it is listed under &#x60;refused&#x60;.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
try {
    val result : RuntimePlugins = apiInstance.runtimePlugins()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimePlugins")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimePlugins")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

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

<a id="runtimeRecipe"></a>
# **runtimeRecipe**
> RuntimeRecipe runtimeRecipe(model, service)

What a GGUF repo runs as on this machine, before anything is downloaded.

For llama.cpp: the repo&#39;s file list read from Hugging Face, and 64 KB of one weights file&#39;s header for its architecture. Answers the quant picked (Q4_K_M when none is named), every quant with its size and whether it fits in about three quarters of the machine&#39;s memory, the vision projector and the speculative-decoding draft the repo ships (with the &#x60;--spec-type&#x60; its name means), and the layout chosen — &#x60;alt&#x60; when the repo also carries the weights as &#x60;.gguf_file&#x60; and only that layout is one the installed llama.cpp knows. A repo whose architecture the installed llama.cpp cannot load is a 400 with &#x60;code: unsupported_arch&#x60;. Nothing is saved; a start pulls the same recipe. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val model : kotlin.String = model_example // kotlin.String | A Hugging Face owner/name, or owner/name:QUANT.
val service : kotlin.String = service_example // kotlin.String | 
try {
    val result : RuntimeRecipe = apiInstance.runtimeRecipe(model, service)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeRecipe")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeRecipe")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **model** | **kotlin.String**| A Hugging Face owner/name, or owner/name:QUANT. | |
| **service** | **kotlin.String**|  | [optional] [default to &quot;llama&quot;] |

### Return type

[**RuntimeRecipe**](RuntimeRecipe.md)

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

<a id="runtimeRemovePlugin"></a>
# **runtimeRemovePlugin**
> RuntimePlugins runtimeRemovePlugin(id)

Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val id : kotlin.String = id_example // kotlin.String | 
try {
    val result : RuntimePlugins = apiInstance.runtimeRemovePlugin(id)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeRemovePlugin")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeRemovePlugin")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**|  | |

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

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

<a id="runtimeService"></a>
# **runtimeService**
> RuntimeActionResult runtimeService(id, runtimeServiceRequest)

Start or stop a catalogue service, or pick a capability container&#39;s model — each runs loopback-only and the gateway points at it.

&#x60;{ action: &#39;start&#39; | &#39;stop&#39; }&#x60;. &#x60;start&#x60; brings the engine up if it is not, runs the service&#39;s container from its kit (SearXNG: &#x60;127.0.0.1:8888&#x60;, JSON on, the limiter off, a random secret, capabilities dropped; &#x60;reranker&#x60; on 8889 and &#x60;opendecision&#x60; on 8890 with the shared model cache mounted, gateway 0.20+) — the first start pulls the image — waits for it to answer, and sets the config that points the gateway at it (&#x60;search.searxng.url&#x60;; &#x60;capabilities.rerank&#x60; / &#x60;capabilities.decide&#x60;, so &#x60;/v1/rerank&#x60; and &#x60;/v1/decide&#x60; are served and listed). &#x60;stop&#x60; stops the container and clears what it set. &#x60;{ action: &#39;model&#39;, model }&#x60; (gateway 0.22+) picks the model a capability container runs — an id from its catalogue (&#x60;GET /v1/runtime&#x60; &#x60;services.&lt;id&gt;.models&#x60;) or a Hugging Face &#x60;owner/name&#x60; — gated by the container ENGINE&#39;s memory (a model it cannot hold is refused with the command that raises the ceiling); the container is re-created with the pick and restarted when it ran. A native engine (&#x60;llama&#x60; and the other model runners) takes the same actions, and more: &#x60;pull&#x60; downloads the picked model with progress (gateway 0.171+: a big file in parallel, resumable ranges), &#x60;cancel&#x60; stops the job on the row (a download keeps its partial file, so &#x60;pull&#x60; again resumes), &#x60;install&#x60; / &#x60;update&#x60; / &#x60;build&#x60; manage the runner, &#x60;tune&#x60; / &#x60;profile&#x60; set the model&#39;s settings, and &#x60;{ action: &#39;delete-model&#39;, model }&#x60; (gateway 0.172+) removes a downloaded model&#39;s files from the disk — refused for the model the engine is running; &#x60;freed&#x60; says how many bytes. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
val id : kotlin.String = id_example // kotlin.String | A service id from `GET /v1/runtime` — searxng, reranker, opendecision, llama, …
val runtimeServiceRequest : RuntimeServiceRequest =  // RuntimeServiceRequest | 
try {
    val result : RuntimeActionResult = apiInstance.runtimeService(id, runtimeServiceRequest)
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeService")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeService")
    e.printStackTrace()
}
```

### Parameters
| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **id** | **kotlin.String**| A service id from &#x60;GET /v1/runtime&#x60; — searxng, reranker, opendecision, llama, … | |
| **runtimeServiceRequest** | [**RuntimeServiceRequest**](RuntimeServiceRequest.md)|  | [optional] |

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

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

<a id="runtimeStatus"></a>
# **runtimeStatus**
> RuntimeDocument runtimeStatus()

The runtime — the process sandbox, what is running now, the container engine, the services.

One document for Settings › Runtime. &#x60;sandbox&#x60; is the bridge&#39;s own (&#x60;/health.sandbox&#x60;: enabled, mode &#x60;open&#x60; | &#x60;allowlist&#x60; | &#x60;none&#x60;, the runtime found, the reason when none, the global &#x60;extras&#x60;, whether a process can get a session of its own, and &#x60;refused&#x60; — the last hosts any process was refused, names only). &#x60;processes&#x60; lists every local MCP server running for the user with its sandbox record and the hosts it was refused, and the warm agent processes. &#x60;engines&#x60; says which container engine exists (&#x60;podman&#x60; first, &#x60;docker&#x60;) and whether it can run a container now; when none does, &#x60;install&#x60; carries the command for this platform — shown to the person, never run by the gateway. &#x60;services&#x60; is the catalogue: &#x60;searxng&#x60; with its state (&#x60;no-engine&#x60; | &#x60;engine-stopped&#x60; | &#x60;absent&#x60; | &#x60;stopped&#x60; | &#x60;running&#x60;), its loopback URL and whether it answers. 

### Example
```kotlin
// Import classes:
//import net.chatpanel.sdk.infrastructure.*
//import net.chatpanel.sdk.models.*

val apiInstance = RuntimeApi()
try {
    val result : RuntimeDocument = apiInstance.runtimeStatus()
    println(result)
} catch (e: ClientException) {
    println("4xx response calling RuntimeApi#runtimeStatus")
    e.printStackTrace()
} catch (e: ServerException) {
    println("5xx response calling RuntimeApi#runtimeStatus")
    e.printStackTrace()
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**RuntimeDocument**](RuntimeDocument.md)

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

