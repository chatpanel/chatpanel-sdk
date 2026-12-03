# ChatPanel::DestinationsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**destinations_add**](DestinationsApi.md#destinations_add) | **POST** /v1/destinations | Add one destination. A name already in use is refused (409), never overwritten. |
| [**destinations_delete**](DestinationsApi.md#destinations_delete) | **DELETE** /v1/destinations/{id} | Remove one destination. |
| [**destinations_get**](DestinationsApi.md#destinations_get) | **GET** /v1/destinations/{id} | One destination. Never a key. |
| [**destinations_list**](DestinationsApi.md#destinations_list) | **GET** /v1/destinations | The gateway&#39;s own models — every API provider and local agent it can route a turn to. Never a key. |
| [**destinations_update**](DestinationsApi.md#destinations_update) | **PUT** /v1/destinations/{id} | Change one destination; an &#x60;id&#x60; in the body different from the path renames it. |


## destinations_add

> <DestinationSaved> destinations_add(destination_input)

Add one destination. A name already in use is refused (409), never overwritten.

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

api_instance = ChatPanel::DestinationsApi.new
destination_input = ChatPanel::DestinationInput.new({id: 'id_example'}) # DestinationInput | 

begin
  # Add one destination. A name already in use is refused (409), never overwritten.
  result = api_instance.destinations_add(destination_input)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_add: #{e}"
end
```

#### Using the destinations_add_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DestinationSaved>, Integer, Hash)> destinations_add_with_http_info(destination_input)

```ruby
begin
  # Add one destination. A name already in use is refused (409), never overwritten.
  data, status_code, headers = api_instance.destinations_add_with_http_info(destination_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DestinationSaved>
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_add_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **destination_input** | [**DestinationInput**](DestinationInput.md) |  |  |

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## destinations_delete

> <DestinationsDelete200Response> destinations_delete(id)

Remove one destination.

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

api_instance = ChatPanel::DestinationsApi.new
id = 'id_example' # String | The destination's name, URL-encoded (\"Example%20AI\").

begin
  # Remove one destination.
  result = api_instance.destinations_delete(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_delete: #{e}"
end
```

#### Using the destinations_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DestinationsDelete200Response>, Integer, Hash)> destinations_delete_with_http_info(id)

```ruby
begin
  # Remove one destination.
  data, status_code, headers = api_instance.destinations_delete_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DestinationsDelete200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |

### Return type

[**DestinationsDelete200Response**](DestinationsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## destinations_get

> <DestinationsGet200Response> destinations_get(id)

One destination. Never a key.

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

api_instance = ChatPanel::DestinationsApi.new
id = 'id_example' # String | The destination's name, URL-encoded (\"Example%20AI\").

begin
  # One destination. Never a key.
  result = api_instance.destinations_get(id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_get: #{e}"
end
```

#### Using the destinations_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DestinationsGet200Response>, Integer, Hash)> destinations_get_with_http_info(id)

```ruby
begin
  # One destination. Never a key.
  data, status_code, headers = api_instance.destinations_get_with_http_info(id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DestinationsGet200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |

### Return type

[**DestinationsGet200Response**](DestinationsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## destinations_list

> <DestinationList> destinations_list

The gateway's own models — every API provider and local agent it can route a turn to. Never a key.

Each API destination says `hasKey` in place of its key, which is write-only. Edit them one at a time with `PUT`/`DELETE /v1/destinations/{id}` — never by replacing the whole list, so a client never deletes what another added. 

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

api_instance = ChatPanel::DestinationsApi.new

begin
  # The gateway's own models — every API provider and local agent it can route a turn to. Never a key.
  result = api_instance.destinations_list
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_list: #{e}"
end
```

#### Using the destinations_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DestinationList>, Integer, Hash)> destinations_list_with_http_info

```ruby
begin
  # The gateway's own models — every API provider and local agent it can route a turn to. Never a key.
  data, status_code, headers = api_instance.destinations_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DestinationList>
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**DestinationList**](DestinationList.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## destinations_update

> <DestinationSaved> destinations_update(id, destination_input)

Change one destination; an `id` in the body different from the path renames it.

The saved key is kept across an edit or a rename only while the base URL is the same host and path. Point the destination at another address without a new `apiKey` and the key is dropped (`keyDropped: true`) — it was given for that host and is never sent to another. 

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

api_instance = ChatPanel::DestinationsApi.new
id = 'id_example' # String | The destination's name, URL-encoded (\"Example%20AI\").
destination_input = ChatPanel::DestinationInput.new({id: 'id_example'}) # DestinationInput | 

begin
  # Change one destination; an `id` in the body different from the path renames it.
  result = api_instance.destinations_update(id, destination_input)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_update: #{e}"
end
```

#### Using the destinations_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<DestinationSaved>, Integer, Hash)> destinations_update_with_http_info(id, destination_input)

```ruby
begin
  # Change one destination; an `id` in the body different from the path renames it.
  data, status_code, headers = api_instance.destinations_update_with_http_info(id, destination_input)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <DestinationSaved>
rescue ChatPanel::ApiError => e
  puts "Error when calling DestinationsApi->destinations_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The destination&#39;s name, URL-encoded (\&quot;Example%20AI\&quot;). |  |
| **destination_input** | [**DestinationInput**](DestinationInput.md) |  |  |

### Return type

[**DestinationSaved**](DestinationSaved.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

