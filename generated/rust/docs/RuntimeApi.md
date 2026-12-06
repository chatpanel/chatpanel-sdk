# \RuntimeApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**runtime_add_plugin**](RuntimeApi.md#runtime_add_plugin) | **POST** /v1/runtime/plugins | Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.
[**runtime_engine**](RuntimeApi.md#runtime_engine) | **POST** /v1/runtime/engines/{name} | Start the container engine (Podman — creates and starts its machine where one is needed).
[**runtime_plan**](RuntimeApi.md#runtime_plan) | **GET** /v1/runtime/plan | Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.
[**runtime_plugins**](RuntimeApi.md#runtime_plugins) | **GET** /v1/runtime/plugins | Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.
[**runtime_recipe**](RuntimeApi.md#runtime_recipe) | **GET** /v1/runtime/recipe | What a GGUF repo runs as on this machine, before anything is downloaded.
[**runtime_remove_plugin**](RuntimeApi.md#runtime_remove_plugin) | **DELETE** /v1/runtime/plugins/{id} | Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.
[**runtime_service**](RuntimeApi.md#runtime_service) | **POST** /v1/runtime/services/{id} | Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.
[**runtime_status**](RuntimeApi.md#runtime_status) | **GET** /v1/runtime | The runtime — the process sandbox, what is running now, the container engine, the services.



## runtime_add_plugin

> models::RuntimePlugins runtime_add_plugin(runtime_add_plugin_request)
Bring an engine — a manifest validated, then saved to ~/.chatpanel/engines (0600). The machine's owner only.

A local manifest names a program to run, so only the gateway's own credential may add one — never an agent, an issued key or a linked phone. Its install command is shown to the person, never run.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**runtime_add_plugin_request** | [**RuntimeAddPluginRequest**](RuntimeAddPluginRequest.md) |  | [required] |

### Return type

[**models::RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_engine

> models::RuntimeActionResult runtime_engine(name, runtime_engine_request)
Start the container engine (Podman — creates and starts its machine where one is needed).

`{ action: 'start' }`. Podman on macOS and Windows runs containers in a machine: made on first start (`podman machine init`), then started. Linux Podman is rootless and needs nothing. Docker is not started by the gateway — the response says so. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**name** | **String** |  | [required] |
**runtime_engine_request** | Option<[**RuntimeEngineRequest**](RuntimeEngineRequest.md)> |  |  |

### Return type

[**models::RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_plan

> models::RuntimePlan runtime_plan(service, model, ctx, need_mb)
Will this local model run now? Weights + the KV cache for the context + 10% headroom, against what is free.

Checked against what Heatwatch (an optional macOS tool on `127.0.0.1:7878`) says is reclaimable NOW, with the apps to close when it is short — or, without Heatwatch, against the machine's total memory, and `source` says which (`heatwatch` | `total-memory`). The KV cache is counted from the model's `config.json` when it is in the gateway's model cache (`contextCounted` says whether it was). A model the catalogue does not list needs `need_mb`. A native service's start makes the same check and refuses a model that does not fit what is free, unless the start says `force: true`. `runtime.heatwatch: false` stops the gateway asking Heatwatch. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**service** | Option<**String**> |  |  |[default to mlx]
**model** | Option<**String**> | A catalogue id or a Hugging Face owner/name; the service's current model when absent. |  |
**ctx** | Option<**i32**> | The context in tokens; the service's own window when absent. |  |
**need_mb** | Option<**i32**> | The model's peak memory while serving, for a model the catalogue does not list. |  |

### Return type

[**models::RuntimePlan**](RuntimePlan.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_plugins

> models::RuntimePlugins runtime_plugins()
Every engine — a brought one's manifest, a built-in's summary — and the manifests refused, with their reasons.

Engines brought as manifests (events engine-manifest.js; hub docs/runtime-plugins.md) are listed beside the built-in ones. A manifest that does not validate is never half-loaded; it is listed under `refused`.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_recipe

> models::RuntimeRecipe runtime_recipe(model, service)
What a GGUF repo runs as on this machine, before anything is downloaded.

For llama.cpp: the repo's file list read from Hugging Face, and 64 KB of one weights file's header for its architecture. Answers the quant picked (Q4_K_M when none is named), every quant with its size and whether it fits in about three quarters of the machine's memory, the vision projector and the speculative-decoding draft the repo ships (with the `--spec-type` its name means), and the layout chosen — `alt` when the repo also carries the weights as `.gguf_file` and only that layout is one the installed llama.cpp knows. A repo whose architecture the installed llama.cpp cannot load is a 400 with `code: unsupported_arch`. Nothing is saved; a start pulls the same recipe. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**model** | **String** | A Hugging Face owner/name, or owner/name:QUANT. | [required] |
**service** | Option<**String**> |  |  |[default to llama]

### Return type

[**models::RuntimeRecipe**](RuntimeRecipe.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_remove_plugin

> models::RuntimePlugins runtime_remove_plugin(id)
Remove an engine brought as a manifest — stopped first. A shipped one cannot be removed, only replaced.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** |  | [required] |

### Return type

[**models::RuntimePlugins**](RuntimePlugins.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_service

> models::RuntimeActionResult runtime_service(id, runtime_service_request)
Start or stop a catalogue service, or pick a capability container's model — each runs loopback-only and the gateway points at it.

`{ action: 'start' | 'stop' }`. `start` brings the engine up if it is not, runs the service's container from its kit (SearXNG: `127.0.0.1:8888`, JSON on, the limiter off, a random secret, capabilities dropped; `reranker` on 8889 and `opendecision` on 8890 with the shared model cache mounted, gateway 0.20+) — the first start pulls the image — waits for it to answer, and sets the config that points the gateway at it (`search.searxng.url`; `capabilities.rerank` / `capabilities.decide`, so `/v1/rerank` and `/v1/decide` are served and listed). `stop` stops the container and clears what it set. `{ action: 'model', model }` (gateway 0.22+) picks the model a capability container runs — an id from its catalogue (`GET /v1/runtime` `services.<id>.models`) or a Hugging Face `owner/name` — gated by the container ENGINE's memory (a model it cannot hold is refused with the command that raises the ceiling); the container is re-created with the pick and restarted when it ran. A native engine (`llama` and the other model runners) takes the same actions, and more: `pull` downloads the picked model with progress (gateway 0.171+: a big file in parallel, resumable ranges), `cancel` stops the job on the row (a download keeps its partial file, so `pull` again resumes), `install` / `update` / `build` manage the runner, `tune` / `profile` set the model's settings, and `{ action: 'delete-model', model }` (gateway 0.172+) removes a downloaded model's files from the disk — refused for the model the engine is running; `freed` says how many bytes. 

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**id** | **String** | A service id from `GET /v1/runtime` — searxng, reranker, opendecision, llama, … | [required] |
**runtime_service_request** | Option<[**RuntimeServiceRequest**](RuntimeServiceRequest.md)> |  |  |

### Return type

[**models::RuntimeActionResult**](RuntimeActionResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## runtime_status

> models::RuntimeDocument runtime_status()
The runtime — the process sandbox, what is running now, the container engine, the services.

One document for Settings › Runtime. `sandbox` is the bridge's own (`/health.sandbox`: enabled, mode `open` | `allowlist` | `none`, the runtime found, the reason when none, the global `extras`, whether a process can get a session of its own, and `refused` — the last hosts any process was refused, names only). `processes` lists every local MCP server running for the user with its sandbox record and the hosts it was refused, and the warm agent processes. `engines` says which container engine exists (`podman` first, `docker`) and whether it can run a container now; when none does, `install` carries the command for this platform — shown to the person, never run by the gateway. `services` is the catalogue: `searxng` with its state (`no-engine` | `engine-stopped` | `absent` | `stopped` | `running`), its loopback URL and whether it answers. 

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::RuntimeDocument**](RuntimeDocument.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

