# ChatPanel.Sdk.Api.ContextApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**ContextConfigureProviders**](ContextApi.md#contextconfigureproviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**ContextProfiles**](ContextApi.md#contextprofiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**ContextProviders**](ContextApi.md#contextproviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**ContextSearch**](ContextApi.md#contextsearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**ContextSyncBucket**](ContextApi.md#contextsyncbucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**ContextTestProvider**](ContextApi.md#contexttestprovider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**ContextUploadToBucket**](ContextApi.md#contextuploadtobucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |

<a id="contextconfigureproviders"></a>
# **ContextConfigureProviders**
> ContextProviderList ContextConfigureProviders (List<ContextProviderEdit> contextProviderEdit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextProviderEdit** | [**List&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md) |  |  |

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers after the edit. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextprofiles"></a>
# **ContextProfiles**
> CloudProfileList ContextProfiles ()

The cloud profiles on the gateway's computer a source can sign with — names, never a key.

Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. 


### Parameters
This endpoint does not need any parameter.
### Return type

[**CloudProfileList**](CloudProfileList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The profiles. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextproviders"></a>
# **ContextProviders**
> ContextProviderList ContextProviders ()

The providers a context search can name — built in and configured — and how each is (never a key or a token).


### Parameters
This endpoint does not need any parameter.
### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The providers. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsearch"></a>
# **ContextSearch**
> ContextResponse ContextSearch (ContextRequest contextRequest, string xChatPanelSources = null)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

`sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.  Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. 


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **contextRequest** | [**ContextRequest**](ContextRequest.md) |  |  |
| **xChatPanelSources** | **string** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional]  |

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The passages, best first, and each provider&#39;s row. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextsyncbucket"></a>
# **ContextSyncBucket**
> Dictionary&lt;string, Object&gt; ContextSyncBucket (string id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The provider id. |  |

### Return type

**Dictionary<string, Object>**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What the run did (&#x60;published&#x60;, &#x60;revision&#x60;, &#x60;add&#x60;/&#x60;change&#x60;/&#x60;remove&#x60; for a build; &#x60;revision&#x60;, &#x60;added&#x60;/&#x60;changed&#x60;/&#x60;removed&#x60; for a pull), or &#x60;{ error }&#x60;. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contexttestprovider"></a>
# **ContextTestProvider**
> ContextTestProvider200Response ContextTestProvider (string id)

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The provider id. |  |

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;{ ok: true, … }&#x60; or &#x60;{ ok: false, error, status? }&#x60;. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **404** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="contextuploadtobucket"></a>
# **ContextUploadToBucket**
> ContextUploadToBucket200Response ContextUploadToBucket (string id, ContextUploadToBucketRequest contextUploadToBucketRequest)

Put a document into a team bucket under its prefix (then a builder indexes it).


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **id** | **string** | The provider id. |  |
| **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md) |  |  |

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Stored. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |
| **502** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

