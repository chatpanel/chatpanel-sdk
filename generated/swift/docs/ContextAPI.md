# ContextAPI

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contextConfigureProviders**](ContextAPI.md#contextconfigureproviders) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
[**contextProfiles**](ContextAPI.md#contextprofiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key.
[**contextProviders**](ContextAPI.md#contextproviders) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token).
[**contextSearch**](ContextAPI.md#contextsearch) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
[**contextSyncBucket**](ContextAPI.md#contextsyncbucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
[**contextTestProvider**](ContextAPI.md#contexttestprovider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word.
[**contextUploadToBucket**](ContextAPI.md#contextuploadtobucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it).


# **contextConfigureProviders**
```swift
    open class func contextConfigureProviders(contextProviderEdit: [ContextProviderEdit], completion: @escaping (_ data: ContextProviderList?, _ error: Error?) -> Void)
```

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextProviderEdit = [ContextProviderEdit(id: "id_example", kind: "kind_example", name: "name_example", enabled: false, remove: false)] // [ContextProviderEdit] | 

// Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
ContextAPI.contextConfigureProviders(contextProviderEdit: contextProviderEdit) { (response, error) in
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
 **contextProviderEdit** | [**[ContextProviderEdit]**](ContextProviderEdit.md) |  | 

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextProfiles**
```swift
    open class func contextProfiles(completion: @escaping (_ data: CloudProfileList?, _ error: Error?) -> Void)
```

The cloud profiles on the gateway's computer a source can sign with — names, never a key.

Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The cloud profiles on the gateway's computer a source can sign with — names, never a key.
ContextAPI.contextProfiles() { (response, error) in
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

[**CloudProfileList**](CloudProfileList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextProviders**
```swift
    open class func contextProviders(completion: @escaping (_ data: ContextProviderList?, _ error: Error?) -> Void)
```

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel


// The providers a context search can name — built in and configured — and how each is (never a key or a token).
ContextAPI.contextProviders() { (response, error) in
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

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextSearch**
```swift
    open class func contextSearch(contextRequest: ContextRequest, xChatPanelSources: XChatPanelSources_contextSearch? = nil, completion: @escaping (_ data: ContextResponse?, _ error: Error?) -> Void)
```

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

`sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.  Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. 

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let contextRequest = ContextRequest(query: "query_example", sources: ["sources_example"], filters: KbFilters(pages: [123], label: "label_example", section: "section_example", form: "form_example", types: ["types_example"], docs: ["docs_example"], notDocs: ["notDocs_example"], tags: ["tags_example"], notTags: ["notTags_example"], policy: "policy_example", asOf: Date(), versions: "versions_example"), maxTokens: 123, limit: 123, deadlineMs: 123, rerank: false) // ContextRequest | 
let xChatPanelSources = "xChatPanelSources_example" // String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one. (optional)

// One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
ContextAPI.contextSearch(contextRequest: contextRequest, xChatPanelSources: xChatPanelSources) { (response, error) in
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
 **contextRequest** | [**ContextRequest**](ContextRequest.md) |  | 
 **xChatPanelSources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] 

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextSyncBucket**
```swift
    open class func contextSyncBucket(id: String, completion: @escaping (_ data: [String: JSONValue]?, _ error: Error?) -> Void)
```

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The provider id.

// Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
ContextAPI.contextSyncBucket(id: id) { (response, error) in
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
 **id** | **String** | The provider id. | 

### Return type

**[String: JSONValue]**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextTestProvider**
```swift
    open class func contextTestProvider(id: String, completion: @escaping (_ data: ContextTestProvider200Response?, _ error: Error?) -> Void)
```

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The provider id.

// One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.
ContextAPI.contextTestProvider(id: id) { (response, error) in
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
 **id** | **String** | The provider id. | 

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contextUploadToBucket**
```swift
    open class func contextUploadToBucket(id: String, contextUploadToBucketRequest: ContextUploadToBucketRequest, completion: @escaping (_ data: ContextUploadToBucket200Response?, _ error: Error?) -> Void)
```

Put a document into a team bucket under its prefix (then a builder indexes it).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ChatPanel

let id = "id_example" // String | The provider id.
let contextUploadToBucketRequest = context_uploadToBucket_request(name: "name_example", data: "data_example") // ContextUploadToBucketRequest | 

// Put a document into a team bucket under its prefix (then a builder indexes it).
ContextAPI.contextUploadToBucket(id: id, contextUploadToBucketRequest: contextUploadToBucketRequest) { (response, error) in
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
 **id** | **String** | The provider id. | 
 **contextUploadToBucketRequest** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md) |  | 

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

