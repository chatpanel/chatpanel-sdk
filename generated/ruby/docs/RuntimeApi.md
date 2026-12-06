# ChatPanel::RuntimeApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**runtime_add_plugin**](RuntimeApi.md#runtime_add_plugin) | **POST** /v1/runtime/plugins | Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine&#39;s owner only. |
| [**runtime_engine**](RuntimeApi.md#runtime_engine) | **POST** /v1/runtime/engines/{name} | Start the container engine (Podman — creates and starts its machine where one is needed). |
| [**runtime_plan**](RuntimeApi.md#runtime_plan) | **GET** /v1/runtime/plan | Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free. |
| [**runtime_plugins**](RuntimeApi.md#runtime_plugins) | **GET** /v1/runtime/plugins | Every engine — a brought one&#39;s manifest, a built-in&#39;s summary — and the manifests refused, with their reasons. |
| [**runtime_recipe**](RuntimeApi.md#runtime_recipe) | **GET** /v1/runtime/recipe | What a GGUF repo runs as on this machine, before anything is downloaded. |
| [**runtime_remove_plugin**](RuntimeApi.md#runtime_remove_plugin) | **DELETE** /v1/runtime/plugins/{id} | Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced. |
| [**runtime_service**](RuntimeApi.md#runtime_service) | **POST** /v1/runtime/services/{id} | Start or stop a catalogue service, or pick a capability container&#39;s model — each runs loopback-only and the gateway points at it. |
| [**runtime_status**](RuntimeApi.md#runtime_status) | **GET** /v1/runtime | The runtime — the process sandbox, what is running now, the container engine, the services. |


## runtime_add_plugin

> <RuntimePlugins> runtime_add_plugin(runtime_add_plugin_request)

Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.

A local manifest names a program to run, so only the gateway's own credential may add one — never an agent, an issued key or a linked phone. Its install command is shown to the person, never run.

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

api_instance = ChatPanel::RuntimeApi.new
runtime_add_plugin_request = ChatPanel::RuntimeAddPluginRequest.new({manifest: 3.56}) # RuntimeAddPluginRequest | 

begin
  # Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.
  result = api_instance.runtime_add_plugin(runtime_add_plugin_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_add_plugin: #{e}"
end
```

#### Using the runtime_add_plugin_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimePlugins>, Integer, Hash)> runtime_add_plugin_with_http_info(runtime_add_plugin_request)

```ruby
begin
  # Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.
  data, status_code, headers = api_instance.runtime_add_plugin_with_http_info(runtime_add_plugin_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimePlugins>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_add_plugin_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **runtime_add_plugin_request** | [**RuntimeAddPluginRequest**](RuntimeAddPluginRequest.md) |  |  |

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## runtime_engine

> <RuntimeActionResult> runtime_engine(name, opts)

Start the container engine (Podman — creates and starts its machine where one is needed).

`{ action: 'start' }`. Podman on macOS and Windows runs containers in a machine: made on first start (`podman machine init`), then started. Linux Podman is rootless and needs nothing. Docker is not started by the gateway — the response says so. 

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

api_instance = ChatPanel::RuntimeApi.new
name = 'podman' # String | 
opts = {
  runtime_engine_request: ChatPanel::RuntimeEngineRequest.new # RuntimeEngineRequest | 
}

begin
  # Start the container engine (Podman — creates and starts its machine where one is needed).
  result = api_instance.runtime_engine(name, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_engine: #{e}"
end
```

#### Using the runtime_engine_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimeActionResult>, Integer, Hash)> runtime_engine_with_http_info(name, opts)

```ruby
begin
  # Start the container engine (Podman — creates and starts its machine where one is needed).
  data, status_code, headers = api_instance.runtime_engine_with_http_info(name, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimeActionResult>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_engine_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  |  |
| **runtime_engine_request** | [**RuntimeEngineRequest**](RuntimeEngineRequest.md) |  | [optional] |

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## runtime_plan

> <RuntimePlan> runtime_plan(opts)

Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.

Checked against what Heatwatch (an optional macOS tool on `127.0.0.1:7878`) says is reclaimable NOW, with the apps to close when it is short — or, without Heatwatch, against the machine's total memory, and `source` says which (`heatwatch` | `total-memory`). The KV cache is counted from the model's `config.json` when it is in the gateway's model cache (`contextCounted` says whether it was). A model the catalogue does not list needs `need_mb`. A native service's start makes the same check and refuses a model that does not fit what is free, unless the start says `force: true`. `runtime.heatwatch: false` stops the gateway asking Heatwatch. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RuntimeApi.new
opts = {
  service: 'service_example', # String | 
  model: 'model_example', # String | A catalogue id or a Hugging Face owner/name; the service's current model when absent.
  ctx: 56, # Integer | The context in tokens; the service's own window when absent.
  need_mb: 56 # Integer | The model's peak memory while serving, for a model the catalogue does not list.
}

begin
  # Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.
  result = api_instance.runtime_plan(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_plan: #{e}"
end
```

#### Using the runtime_plan_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimePlan>, Integer, Hash)> runtime_plan_with_http_info(opts)

```ruby
begin
  # Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.
  data, status_code, headers = api_instance.runtime_plan_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimePlan>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_plan_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **service** | **String** |  | [optional][default to &#39;mlx&#39;] |
| **model** | **String** | A catalogue id or a Hugging Face owner/name; the service&#39;s current model when absent. | [optional] |
| **ctx** | **Integer** | The context in tokens; the service&#39;s own window when absent. | [optional] |
| **need_mb** | **Integer** | The model&#39;s peak memory while serving, for a model the catalogue does not list. | [optional] |

### Return type

[**RuntimePlan**](RuntimePlan.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## runtime_plugins

> <RuntimePlugins> runtime_plugins

Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.

Engines brought as manifests (events engine-manifest.js; hub docs/runtime-plugins.md) are listed beside the built-in ones. A manifest that does not validate is never half-loaded; it is listed under `refused`.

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

api_instance = ChatPanel::RuntimeApi.new

begin
  # Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.
  result = api_instance.runtime_plugins
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_plugins: #{e}"
end
```

#### Using the runtime_plugins_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimePlugins>, Integer, Hash)> runtime_plugins_with_http_info

```ruby
begin
  # Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.
  data, status_code, headers = api_instance.runtime_plugins_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimePlugins>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_plugins_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## runtime_recipe

> <RuntimeRecipe> runtime_recipe(model, opts)

What a GGUF repo runs as on this machine, before anything is downloaded.

For llama.cpp: the repo's file list read from Hugging Face, and 64 KB of one weights file's header for its architecture. Answers the quant picked (Q4_K_M when none is named), every quant with its size and whether it fits in about three quarters of the machine's memory, the vision projector and the speculative-decoding draft the repo ships (with the `--spec-type` its name means), and the layout chosen — `alt` when the repo also carries the weights as `.gguf_file` and only that layout is one the installed llama.cpp knows. A repo whose architecture the installed llama.cpp cannot load is a 400 with `code: unsupported_arch`. Nothing is saved; a start pulls the same recipe. 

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

api_instance = ChatPanel::RuntimeApi.new
model = 'model_example' # String | A Hugging Face owner/name, or owner/name:QUANT.
opts = {
  service: 'service_example' # String | 
}

begin
  # What a GGUF repo runs as on this machine, before anything is downloaded.
  result = api_instance.runtime_recipe(model, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_recipe: #{e}"
end
```

#### Using the runtime_recipe_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimeRecipe>, Integer, Hash)> runtime_recipe_with_http_info(model, opts)

```ruby
begin
  # What a GGUF repo runs as on this machine, before anything is downloaded.
  data, status_code, headers = api_instance.runtime_recipe_with_http_info(model, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimeRecipe>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_recipe_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** | A Hugging Face owner/name, or owner/name:QUANT. |  |
| **service** | **String** |  | [optional][default to &#39;llama&#39;] |

### Return type

[**RuntimeRecipe**](RuntimeRecipe.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## runtime_remove_plugin

> <RuntimePlugins> runtime_remove_plugin(id)

Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.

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

api_instance = ChatPanel::RuntimeApi.new
id = 'id_example' # String | 

begin
  # Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.
  result = api_instance.runtime_remove_plugin(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_remove_plugin: #{e}"
end
```

#### Using the runtime_remove_plugin_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimePlugins>, Integer, Hash)> runtime_remove_plugin_with_http_info(id)

```ruby
begin
  # Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.
  data, status_code, headers = api_instance.runtime_remove_plugin_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimePlugins>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_remove_plugin_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |

### Return type

[**RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## runtime_service

> <RuntimeActionResult> runtime_service(id, opts)

Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.

`{ action: 'start' | 'stop' }`. `start` brings the engine up if it is not, runs the service's container from its kit (SearXNG: `127.0.0.1:8888`, JSON on, the limiter off, a random secret, capabilities dropped; `reranker` on 8889 and `opendecision` on 8890 with the shared model cache mounted, gateway 0.20+) — the first start pulls the image — waits for it to answer, and sets the config that points the gateway at it (`search.searxng.url`; `capabilities.rerank` / `capabilities.decide`, so `/v1/rerank` and `/v1/decide` are served and listed). `stop` stops the container and clears what it set. `{ action: 'model', model }` (gateway 0.22+) picks the model a capability container runs — an id from its catalogue (`GET /v1/runtime` `services.<id>.models`) or a Hugging Face `owner/name` — gated by the container ENGINE's memory (a model it cannot hold is refused with the command that raises the ceiling); the container is re-created with the pick and restarted when it ran. A native engine (`llama` and the other model runners) takes the same actions, and more: `pull` downloads the picked model with progress (gateway 0.171+: a big file in parallel, resumable ranges), `cancel` stops the job on the row (a download keeps its partial file, so `pull` again resumes), `install` / `update` / `build` manage the runner, `tune` / `profile` set the model's settings, and `{ action: 'delete-model', model }` (gateway 0.172+) removes a downloaded model's files from the disk — refused for the model the engine is running; `freed` says how many bytes. 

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

api_instance = ChatPanel::RuntimeApi.new
id = 'id_example' # String | A service id from `GET /v1/runtime` — searxng, reranker, opendecision, llama, …
opts = {
  runtime_service_request: ChatPanel::RuntimeServiceRequest.new # RuntimeServiceRequest | 
}

begin
  # Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.
  result = api_instance.runtime_service(id, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_service: #{e}"
end
```

#### Using the runtime_service_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimeActionResult>, Integer, Hash)> runtime_service_with_http_info(id, opts)

```ruby
begin
  # Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.
  data, status_code, headers = api_instance.runtime_service_with_http_info(id, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimeActionResult>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_service_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | A service id from &#x60;GET /v1/runtime&#x60; — searxng, reranker, opendecision, llama, … |  |
| **runtime_service_request** | [**RuntimeServiceRequest**](RuntimeServiceRequest.md) |  | [optional] |

### Return type

[**RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## runtime_status

> <RuntimeDocument> runtime_status

The runtime — the process sandbox, what is running now, the container engine, the services.

One document for Settings › Runtime. `sandbox` is the bridge's own (`/health.sandbox`: enabled, mode `open` | `allowlist` | `none`, the runtime found, the reason when none, the global `extras`, whether a process can get a session of its own, and `refused` — the last hosts any process was refused, names only). `processes` lists every local MCP server running for the user with its sandbox record and the hosts it was refused, and the warm agent processes. `engines` says which container engine exists (`podman` first, `docker`) and whether it can run a container now; when none does, `install` carries the command for this platform — shown to the person, never run by the gateway. `services` is the catalogue: `searxng` with its state (`no-engine` | `engine-stopped` | `absent` | `stopped` | `running`), its loopback URL and whether it answers. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::RuntimeApi.new

begin
  # The runtime — the process sandbox, what is running now, the container engine, the services.
  result = api_instance.runtime_status
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_status: #{e}"
end
```

#### Using the runtime_status_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RuntimeDocument>, Integer, Hash)> runtime_status_with_http_info

```ruby
begin
  # The runtime — the process sandbox, what is running now, the container engine, the services.
  data, status_code, headers = api_instance.runtime_status_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RuntimeDocument>
rescue ChatPanel::ApiError => e
  puts "Error when calling RuntimeApi->runtime_status_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**RuntimeDocument**](RuntimeDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

