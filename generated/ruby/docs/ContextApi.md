# ChatPanel::ContextApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**context_configure_providers**](ContextApi.md#context_configure_providers) | **POST** /v1/context/providers | Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only. |
| [**context_profiles**](ContextApi.md#context_profiles) | **GET** /v1/context/profiles | The cloud profiles on the gateway&#39;s computer a source can sign with — names, never a key. |
| [**context_providers**](ContextApi.md#context_providers) | **GET** /v1/context/providers | The providers a context search can name — built in and configured — and how each is (never a key or a token). |
| [**context_search**](ContextApi.md#context_search) | **POST** /v1/context | One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from. |
| [**context_sync_bucket**](ContextApi.md#context_sync_bucket) | **POST** /v1/context/providers/{id}/sync | Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it. |
| [**context_test_provider**](ContextApi.md#context_test_provider) | **POST** /v1/context/providers/{id}/test | One cheap call to a configured provider — a page of a bucket&#39;s listing, a gateway&#39;s base list, a Retrieve — with its own error word for word. |
| [**context_upload_to_bucket**](ContextApi.md#context_upload_to_bucket) | **POST** /v1/context/providers/{id}/upload | Put a document into a team bucket under its prefix (then a builder indexes it). |


## context_configure_providers

> <ContextProviderList> context_configure_providers(context_provider_edit)

Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.

A list of edits, each naming an `id`; `{ id, remove: true }` drops one. A secret an edit leaves out (or sends empty) is kept, `null` clears it. A bad entry is a 400 and nothing changes. 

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

api_instance = ChatPanel::ContextApi.new
context_provider_edit = [ChatPanel::ContextProviderEdit.new({id: 'id_example'})] # Array<ContextProviderEdit> | 

begin
  # Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
  result = api_instance.context_configure_providers(context_provider_edit)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_configure_providers: #{e}"
end
```

#### Using the context_configure_providers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextProviderList>, Integer, Hash)> context_configure_providers_with_http_info(context_provider_edit)

```ruby
begin
  # Add, change or remove configured providers — a Bedrock knowledge base, another gateway, a team bucket. Keys are write-only.
  data, status_code, headers = api_instance.context_configure_providers_with_http_info(context_provider_edit)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextProviderList>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_configure_providers_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_provider_edit** | [**Array&lt;ContextProviderEdit&gt;**](ContextProviderEdit.md) |  |  |

### Return type

[**ContextProviderList**](ContextProviderList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## context_profiles

> <CloudProfileList> context_profiles

The cloud profiles on the gateway's computer a source can sign with — names, never a key.

Read from the shared credentials file (`~/.aws/credentials` + `~/.aws/config`, or `AWS_SHARED_CREDENTIALS_FILE` / `AWS_CONFIG_FILE`) and the OCI config (`~/.oci/config`, or `OCI_CLI_CONFIG_FILE`). A bucket or Bedrock source names one as `credentials: { profile, from }`; the gateway reads its keys from the file at each call. A profile that signs another way (SSO, `credential_process`, a role) is listed with `usable: false` and why. 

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

api_instance = ChatPanel::ContextApi.new

begin
  # The cloud profiles on the gateway's computer a source can sign with — names, never a key.
  result = api_instance.context_profiles
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_profiles: #{e}"
end
```

#### Using the context_profiles_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<CloudProfileList>, Integer, Hash)> context_profiles_with_http_info

```ruby
begin
  # The cloud profiles on the gateway's computer a source can sign with — names, never a key.
  data, status_code, headers = api_instance.context_profiles_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <CloudProfileList>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_profiles_with_http_info: #{e}"
end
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


## context_providers

> <ContextProviderList> context_providers

The providers a context search can name — built in and configured — and how each is (never a key or a token).

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::ContextApi.new

begin
  # The providers a context search can name — built in and configured — and how each is (never a key or a token).
  result = api_instance.context_providers
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_providers: #{e}"
end
```

#### Using the context_providers_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextProviderList>, Integer, Hash)> context_providers_with_http_info

```ruby
begin
  # The providers a context search can name — built in and configured — and how each is (never a key or a token).
  data, status_code, headers = api_instance.context_providers_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextProviderList>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_providers_with_http_info: #{e}"
end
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


## context_search

> <ContextResponse> context_search(context_request, opts)

One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.

`sources` picks the providers: `kb:*` (every base, the default), `kb:<id>`, `web`, `web:<api>` (a search API the person added, e.g. `web:brave`), `bedrock:<id>`, `gw:<id>` (another ChatPanel gateway) or `gw:<id>:kb:<base>`. Every provider is asked in parallel with its own deadline; the answers are normalized, deduplicated, fused by rank across providers (their scores are not comparable), reordered by the gateway's reranker when it answers, and packed greedily to `max_tokens`. `providers` says, per provider, how long it took, how many passages it gave and why it did not answer. A REMOTE provider gets the query after the deterministic redaction and is not asked when redaction fails; a gateway the person marked `trusted` gets it as typed. A caller without the token reaches the bases its grants allow and the web search, never a provider that spends the person's cloud account.  Under \"My material only\" (gateway 0.245.0+, see `X-ChatPanel-Sources`) this route still answers 200 from the person's own bases: a web source (`web`, `web:<api>`) is not asked, gives no passage, and its row in `providers` carries the reason in `error`. 

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::ContextApi.new
context_request = ChatPanel::ContextRequest.new({query: 'query_example'}) # ContextRequest | 
opts = {
  x_chat_panel_sources: 'mine-only' # String | Whose information this request may reach (gateway 0.245.0+): `mine-only` — the person's own material, nothing online; `mine-first` — the default; `web-first`. Absent, or a value the gateway does not know, is the person's own setting (unset: `mine-first`; a setting that cannot be read: `mine-only`). Any caller may narrow one request to `mine-only`. `mine-first` and `web-first` reopen the web the person closed only from the person's own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is `mine-only`. Nothing a request asks is kept for the next one.
}

begin
  # One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
  result = api_instance.context_search(context_request, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_search: #{e}"
end
```

#### Using the context_search_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextResponse>, Integer, Hash)> context_search_with_http_info(context_request, opts)

```ruby
begin
  # One search across every knowledge provider — ranked across sources, packed to max_tokens, each passage saying where it came from.
  data, status_code, headers = api_instance.context_search_with_http_info(context_request, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextResponse>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_search_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_request** | [**ContextRequest**](ContextRequest.md) |  |  |
| **x_chat_panel_sources** | **String** | Whose information this request may reach (gateway 0.245.0+): &#x60;mine-only&#x60; — the person&#39;s own material, nothing online; &#x60;mine-first&#x60; — the default; &#x60;web-first&#x60;. Absent, or a value the gateway does not know, is the person&#39;s own setting (unset: &#x60;mine-first&#x60;; a setting that cannot be read: &#x60;mine-only&#x60;). Any caller may narrow one request to &#x60;mine-only&#x60;. &#x60;mine-first&#x60; and &#x60;web-first&#x60; reopen the web the person closed only from the person&#39;s own client on this computer — the gateway token or the ChatPanel extension, not an app key, a signed-in device or a linked device; from anyone else they are ignored when the setting is &#x60;mine-only&#x60;. Nothing a request asks is kept for the next one. | [optional] |

### Return type

[**ContextResponse**](ContextResponse.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## context_sync_bucket

> Hash&lt;String, Object&gt; context_sync_bucket(id)

Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.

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

api_instance = ChatPanel::ContextApi.new
id = 'id_example' # String | The provider id.

begin
  # Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
  result = api_instance.context_sync_bucket(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_sync_bucket: #{e}"
end
```

#### Using the context_sync_bucket_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(Hash&lt;String, Object&gt;, Integer, Hash)> context_sync_bucket_with_http_info(id)

```ruby
begin
  # Run a team bucket now — a builder indexes what changed and publishes the next revision; a replica fetches it.
  data, status_code, headers = api_instance.context_sync_bucket_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => Hash&lt;String, Object&gt;
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_sync_bucket_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The provider id. |  |

### Return type

**Hash&lt;String, Object&gt;**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## context_test_provider

> <ContextTestProvider200Response> context_test_provider(id)

One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.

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

api_instance = ChatPanel::ContextApi.new
id = 'id_example' # String | The provider id.

begin
  # One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.
  result = api_instance.context_test_provider(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_test_provider: #{e}"
end
```

#### Using the context_test_provider_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextTestProvider200Response>, Integer, Hash)> context_test_provider_with_http_info(id)

```ruby
begin
  # One cheap call to a configured provider — a page of a bucket's listing, a gateway's base list, a Retrieve — with its own error word for word.
  data, status_code, headers = api_instance.context_test_provider_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextTestProvider200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_test_provider_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The provider id. |  |

### Return type

[**ContextTestProvider200Response**](ContextTestProvider200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## context_upload_to_bucket

> <ContextUploadToBucket200Response> context_upload_to_bucket(id, context_upload_to_bucket_request)

Put a document into a team bucket under its prefix (then a builder indexes it).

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

api_instance = ChatPanel::ContextApi.new
id = 'id_example' # String | The provider id.
context_upload_to_bucket_request = ChatPanel::ContextUploadToBucketRequest.new({name: 'name_example', data: 'data_example'}) # ContextUploadToBucketRequest | 

begin
  # Put a document into a team bucket under its prefix (then a builder indexes it).
  result = api_instance.context_upload_to_bucket(id, context_upload_to_bucket_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_upload_to_bucket: #{e}"
end
```

#### Using the context_upload_to_bucket_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextUploadToBucket200Response>, Integer, Hash)> context_upload_to_bucket_with_http_info(id, context_upload_to_bucket_request)

```ruby
begin
  # Put a document into a team bucket under its prefix (then a builder indexes it).
  data, status_code, headers = api_instance.context_upload_to_bucket_with_http_info(id, context_upload_to_bucket_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextUploadToBucket200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextApi->context_upload_to_bucket_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The provider id. |  |
| **context_upload_to_bucket_request** | [**ContextUploadToBucketRequest**](ContextUploadToBucketRequest.md) |  |  |

### Return type

[**ContextUploadToBucket200Response**](ContextUploadToBucket200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

