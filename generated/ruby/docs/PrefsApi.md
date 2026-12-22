# ChatPanel::PrefsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**prefs_delete**](PrefsApi.md#prefs_delete) | **DELETE** /v1/prefs | Remove one section. |
| [**prefs_events**](PrefsApi.md#prefs_events) | **GET** /v1/prefs/events | Live — which sections another client wrote. |
| [**prefs_export_settings**](PrefsApi.md#prefs_export_settings) | **GET** /v1/settings/export | Every setting and key, to move to a new machine. |
| [**prefs_get**](PrefsApi.md#prefs_get) | **GET** /v1/prefs | The shared sections, or only their stamps. |
| [**prefs_import_settings**](PrefsApi.md#prefs_import_settings) | **POST** /v1/settings/import | Put an export from another machine back. |
| [**prefs_put**](PrefsApi.md#prefs_put) | **POST** /v1/prefs | Write sections; per-section last-writer-wins by stamp. |


## prefs_delete

> <PrefsDelete200Response> prefs_delete(section)

Remove one section.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::PrefsApi.new
section = 'section_example' # String | 

begin
  # Remove one section.
  result = api_instance.prefs_delete(section)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_delete: #{e}"
end
```

#### Using the prefs_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PrefsDelete200Response>, Integer, Hash)> prefs_delete_with_http_info(section)

```ruby
begin
  # Remove one section.
  data, status_code, headers = api_instance.prefs_delete_with_http_info(section)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PrefsDelete200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **section** | **String** |  |  |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## prefs_events

> String prefs_events

Live — which sections another client wrote.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::PrefsApi.new

begin
  # Live — which sections another client wrote.
  result = api_instance.prefs_events
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_events: #{e}"
end
```

#### Using the prefs_events_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> prefs_events_with_http_info

```ruby
begin
  # Live — which sections another client wrote.
  data, status_code, headers = api_instance.prefs_events_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_events_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream


## prefs_export_settings

> <SettingsExport> prefs_export_settings

Every setting and key, to move to a new machine.

The shared settings tree (the prefs document's sections) and the gateway's own config — destinations with their keys, search APIs with theirs, redaction, tools, sandbox hosts. What belongs to this machine (its address, tokens, Pro, the Link route, the engines the Runtime installed, paths) is left out and named in `gateway.notCarried`. The answer carries secrets: seal it (an encrypted ChatPanel backup) before it leaves the loopback.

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

api_instance = ChatPanel::PrefsApi.new

begin
  # Every setting and key, to move to a new machine.
  result = api_instance.prefs_export_settings
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_export_settings: #{e}"
end
```

#### Using the prefs_export_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SettingsExport>, Integer, Hash)> prefs_export_settings_with_http_info

```ruby
begin
  # Every setting and key, to move to a new machine.
  data, status_code, headers = api_instance.prefs_export_settings_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SettingsExport>
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_export_settings_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**SettingsExport**](SettingsExport.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## prefs_get

> <Prefs> prefs_get(opts)

The shared sections, or only their stamps.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::PrefsApi.new
opts = {
  section: 'section_example', # String | 
  stamps: true # Boolean | Only `{ revision, stamps }`.
}

begin
  # The shared sections, or only their stamps.
  result = api_instance.prefs_get(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_get: #{e}"
end
```

#### Using the prefs_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<Prefs>, Integer, Hash)> prefs_get_with_http_info(opts)

```ruby
begin
  # The shared sections, or only their stamps.
  data, status_code, headers = api_instance.prefs_get_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <Prefs>
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **section** | **String** |  | [optional] |
| **stamps** | **Boolean** | Only &#x60;{ revision, stamps }&#x60;. | [optional] |

### Return type

[**Prefs**](Prefs.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## prefs_import_settings

> <SettingsImportResult> prefs_import_settings(settings_import)

Put an export from another machine back.

`settings` goes to the prefs document stamped now, so every client takes it; `gateway` is merged into the config and validated as a settings save is — a refused part refuses the whole import. This machine's own address, tokens and paths are never taken from the file.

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

api_instance = ChatPanel::PrefsApi.new
settings_import = ChatPanel::SettingsImport.new # SettingsImport | 

begin
  # Put an export from another machine back.
  result = api_instance.prefs_import_settings(settings_import)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_import_settings: #{e}"
end
```

#### Using the prefs_import_settings_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<SettingsImportResult>, Integer, Hash)> prefs_import_settings_with_http_info(settings_import)

```ruby
begin
  # Put an export from another machine back.
  data, status_code, headers = api_instance.prefs_import_settings_with_http_info(settings_import)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <SettingsImportResult>
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_import_settings_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **settings_import** | [**SettingsImport**](SettingsImport.md) |  |  |

### Return type

[**SettingsImportResult**](SettingsImportResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## prefs_put

> <PrefsWriteResult> prefs_put(prefs_write)

Write sections; per-section last-writer-wins by stamp.

### Examples

```ruby
require 'time'
require 'chatpanel'
# setup authorization
ChatPanel.configure do |config|
  # Configure Bearer authorization: gatewayToken
  config.access_token = 'YOUR_BEARER_TOKEN'
end

api_instance = ChatPanel::PrefsApi.new
prefs_write = ChatPanel::PrefsWrite.new({sections: { key: ChatPanel::PrefSection.new({value: 3.56})}}) # PrefsWrite | 

begin
  # Write sections; per-section last-writer-wins by stamp.
  result = api_instance.prefs_put(prefs_write)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_put: #{e}"
end
```

#### Using the prefs_put_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PrefsWriteResult>, Integer, Hash)> prefs_put_with_http_info(prefs_write)

```ruby
begin
  # Write sections; per-section last-writer-wins by stamp.
  data, status_code, headers = api_instance.prefs_put_with_http_info(prefs_write)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PrefsWriteResult>
rescue ChatPanel::ApiError => e
  puts "Error when calling PrefsApi->prefs_put_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **prefs_write** | [**PrefsWrite**](PrefsWrite.md) |  |  |

### Return type

[**PrefsWriteResult**](PrefsWriteResult.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

