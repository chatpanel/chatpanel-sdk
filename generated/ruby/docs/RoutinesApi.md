# ChatPanel::RoutinesApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**routines_create**](RoutinesApi.md#routines_create) | **POST** /v1/routines | Make a routine — a goal the task host starts as a fresh task on a schedule. |
| [**routines_delete**](RoutinesApi.md#routines_delete) | **DELETE** /v1/routines/{routineId} | Delete a routine. The tasks it started stay. |
| [**routines_get**](RoutinesApi.md#routines_get) | **GET** /v1/routines/{routineId} | One routine, with its goal. |
| [**routines_list**](RoutinesApi.md#routines_list) | **GET** /v1/routines | Routines, oldest first, as list rows — no goal. |
| [**routines_run**](RoutinesApi.md#routines_run) | **POST** /v1/routines/{routineId}/run | Start a run now. The schedule stays where it was; a run still going is a 409. |
| [**routines_update**](RoutinesApi.md#routines_update) | **POST** /v1/routines/{routineId} | Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on. |


## routines_create

> <InlineObject1> routines_create(routine_create)

Make a routine — a goal the task host starts as a fresh task on a schedule.

Each run is a new task (`from: schedule`) in the routine's approval mode, so its asks reach the person wherever task asks do. A routine runs at most every 15 minutes; a run whose last run is still going or waiting is skipped and the routine's `note` says so. Missed runs while the computer was off follow `onMissed`. At most 50 routines. 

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

api_instance = ChatPanel::RoutinesApi.new
routine_create = ChatPanel::RoutineCreate.new({goal: 'goal_example', schedule: ChatPanel::Schedule.new({kind: 'once'})}) # RoutineCreate | 

begin
  # Make a routine — a goal the task host starts as a fresh task on a schedule.
  result = api_instance.routines_create(routine_create)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_create: #{e}"
end
```

#### Using the routines_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject1>, Integer, Hash)> routines_create_with_http_info(routine_create)

```ruby
begin
  # Make a routine — a goal the task host starts as a fresh task on a schedule.
  data, status_code, headers = api_instance.routines_create_with_http_info(routine_create)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject1>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routine_create** | [**RoutineCreate**](RoutineCreate.md) |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## routines_delete

> <PrefsDelete200Response> routines_delete(routine_id)

Delete a routine. The tasks it started stay.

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

api_instance = ChatPanel::RoutinesApi.new
routine_id = 'routine_id_example' # String | 

begin
  # Delete a routine. The tasks it started stay.
  result = api_instance.routines_delete(routine_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_delete: #{e}"
end
```

#### Using the routines_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PrefsDelete200Response>, Integer, Hash)> routines_delete_with_http_info(routine_id)

```ruby
begin
  # Delete a routine. The tasks it started stay.
  data, status_code, headers = api_instance.routines_delete_with_http_info(routine_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PrefsDelete200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routine_id** | **String** |  |  |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## routines_get

> <InlineObject1> routines_get(routine_id)

One routine, with its goal.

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

api_instance = ChatPanel::RoutinesApi.new
routine_id = 'routine_id_example' # String | 

begin
  # One routine, with its goal.
  result = api_instance.routines_get(routine_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_get: #{e}"
end
```

#### Using the routines_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject1>, Integer, Hash)> routines_get_with_http_info(routine_id)

```ruby
begin
  # One routine, with its goal.
  data, status_code, headers = api_instance.routines_get_with_http_info(routine_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject1>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routine_id** | **String** |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## routines_list

> <RoutinesList200Response> routines_list

Routines, oldest first, as list rows — no goal.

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

api_instance = ChatPanel::RoutinesApi.new

begin
  # Routines, oldest first, as list rows — no goal.
  result = api_instance.routines_list
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_list: #{e}"
end
```

#### Using the routines_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RoutinesList200Response>, Integer, Hash)> routines_list_with_http_info

```ruby
begin
  # Routines, oldest first, as list rows — no goal.
  data, status_code, headers = api_instance.routines_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RoutinesList200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**RoutinesList200Response**](RoutinesList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## routines_run

> <RoutinesRun200Response> routines_run(routine_id)

Start a run now. The schedule stays where it was; a run still going is a 409.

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

api_instance = ChatPanel::RoutinesApi.new
routine_id = 'routine_id_example' # String | 

begin
  # Start a run now. The schedule stays where it was; a run still going is a 409.
  result = api_instance.routines_run(routine_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_run: #{e}"
end
```

#### Using the routines_run_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<RoutinesRun200Response>, Integer, Hash)> routines_run_with_http_info(routine_id)

```ruby
begin
  # Start a run now. The schedule stays where it was; a run still going is a 409.
  data, status_code, headers = api_instance.routines_run_with_http_info(routine_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <RoutinesRun200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_run_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routine_id** | **String** |  |  |

### Return type

[**RoutinesRun200Response**](RoutinesRun200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## routines_update

> <InlineObject1> routines_update(routine_id, routine_patch)

Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.

Switching one back on, or moving its schedule, starts it from now; the runs it missed while off are not owed.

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

api_instance = ChatPanel::RoutinesApi.new
routine_id = 'routine_id_example' # String | 
routine_patch = ChatPanel::RoutinePatch.new # RoutinePatch | 

begin
  # Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.
  result = api_instance.routines_update(routine_id, routine_patch)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_update: #{e}"
end
```

#### Using the routines_update_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject1>, Integer, Hash)> routines_update_with_http_info(routine_id, routine_patch)

```ruby
begin
  # Change a routine — its goal, schedule, mode, model, budget, missed-run policy, or switch it off and on.
  data, status_code, headers = api_instance.routines_update_with_http_info(routine_id, routine_patch)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject1>
rescue ChatPanel::ApiError => e
  puts "Error when calling RoutinesApi->routines_update_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **routine_id** | **String** |  |  |
| **routine_patch** | [**RoutinePatch**](RoutinePatch.md) |  |  |

### Return type

[**InlineObject1**](InlineObject1.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

