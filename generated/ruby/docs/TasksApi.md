# ChatPanel::TasksApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**tasks_answer**](TasksApi.md#tasks_answer) | **POST** /v1/tasks/{taskId}/answer | Answer what a task waits on — one of the choices its need lists. |
| [**tasks_create**](TasksApi.md#tasks_create) | **POST** /v1/tasks | Start a task — a goal the agent carries out on its own, in a browser of its own. |
| [**tasks_delete**](TasksApi.md#tasks_delete) | **DELETE** /v1/tasks/{taskId} | Remove a finished task; a live one is refused — stop it first. |
| [**tasks_follow**](TasksApi.md#tasks_follow) | **GET** /v1/tasks/{taskId}/events | Follow one task live — the whole record now, then again on every move. |
| [**tasks_follow_up**](TasksApi.md#tasks_follow_up) | **POST** /v1/tasks/{taskId}/follow-up | Follow up an ended task in the same task — it runs again with these words. |
| [**tasks_get**](TasksApi.md#tasks_get) | **GET** /v1/tasks/{taskId} | One task — the whole record — goal, step log, what it waits on, its result — and its list row. |
| [**tasks_list**](TasksApi.md#tasks_list) | **GET** /v1/tasks | Agent tasks, newest first, as list rows — no goal, no log. |
| [**tasks_open_browser**](TasksApi.md#tasks_open_browser) | **POST** /v1/tasks/browser/open | Open the tasks&#39; own browser on this screen, to sign in to sites. |
| [**tasks_resume**](TasksApi.md#tasks_resume) | **POST** /v1/tasks/{taskId}/resume | Let a paused task go on, optionally with more budget. |
| [**tasks_screen**](TasksApi.md#tasks_screen) | **GET** /v1/tasks/{taskId}/screen | Watch — a picture of the task&#39;s browser tab now. |
| [**tasks_set_approvals**](TasksApi.md#tasks_set_approvals) | **POST** /v1/tasks/{taskId}/approvals | Change who says yes to the task&#39;s commits — ask, auto or never — read at its next commit. |
| [**tasks_show**](TasksApi.md#tasks_show) | **POST** /v1/tasks/show | Show a task&#39;s browser window on this computer — never from another device. |
| [**tasks_steer**](TasksApi.md#tasks_steer) | **POST** /v1/tasks/{taskId}/steer | Tell a task something while it runs; it reads it at its next step. |
| [**tasks_stop**](TasksApi.md#tasks_stop) | **POST** /v1/tasks/{taskId}/stop | Stop a task, in any state that is not already final. |
| [**tasks_stream**](TasksApi.md#tasks_stream) | **GET** /v1/tasks/stream | Task changes, pushed — &#x60;hello&#x60; once, then a &#x60;task&#x60; notice whenever one is created, moves or is removed, and &#x60;text&#x60; while a task&#39;s model writes. |


## tasks_answer

> <InlineObject2> tasks_answer(task_id, tasks_answer_request)

Answer what a task waits on — one of the choices its need lists.

`takeover` takes done, skip or stop; `approve` takes allow, deny or stop; `question` takes reply (with text) or stop. An ask answered elsewhere or expired is a 409. An ask nobody answers within 30 minutes pauses the task — silence approves nothing.  `via: channel` marks an answer relayed from a chat app (Telegram), which is not end-to-end encrypted: it may say no to anything, but `allow` on an approval whose `commit` is always asked (pay, book, delete, signin, account, publish) or unknown is a 400 — that yes is given only in ChatPanel itself. Since 0.189.0. 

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 
tasks_answer_request = ChatPanel::TasksAnswerRequest.new({need_id: 'need_id_example', choice: 'done'}) # TasksAnswerRequest | 

begin
  # Answer what a task waits on — one of the choices its need lists.
  result = api_instance.tasks_answer(task_id, tasks_answer_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_answer: #{e}"
end
```

#### Using the tasks_answer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_answer_with_http_info(task_id, tasks_answer_request)

```ruby
begin
  # Answer what a task waits on — one of the choices its need lists.
  data, status_code, headers = api_instance.tasks_answer_with_http_info(task_id, tasks_answer_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_answer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |
| **tasks_answer_request** | [**TasksAnswerRequest**](TasksAnswerRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_create

> <InlineObject2> tasks_create(task_create)

Start a task — a goal the agent carries out on its own, in a browser of its own.

Queued at once and picked up by the gateway's task host, which runs it with every window closed and resumes it after a restart. The model is the one named here, else the gateway's `tasks.model`. A payment, a booking or sending the person's details waits for their Allow; a sign-in or a bot check shows the browser window and waits for I'm done. 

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

api_instance = ChatPanel::TasksApi.new
task_create = ChatPanel::TaskCreate.new({goal: 'goal_example'}) # TaskCreate | 

begin
  # Start a task — a goal the agent carries out on its own, in a browser of its own.
  result = api_instance.tasks_create(task_create)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_create: #{e}"
end
```

#### Using the tasks_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_create_with_http_info(task_create)

```ruby
begin
  # Start a task — a goal the agent carries out on its own, in a browser of its own.
  data, status_code, headers = api_instance.tasks_create_with_http_info(task_create)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_create** | [**TaskCreate**](TaskCreate.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_delete

> <PrefsDelete200Response> tasks_delete(task_id)

Remove a finished task; a live one is refused — stop it first.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 

begin
  # Remove a finished task; a live one is refused — stop it first.
  result = api_instance.tasks_delete(task_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_delete: #{e}"
end
```

#### Using the tasks_delete_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<PrefsDelete200Response>, Integer, Hash)> tasks_delete_with_http_info(task_id)

```ruby
begin
  # Remove a finished task; a live one is refused — stop it first.
  data, status_code, headers = api_instance.tasks_delete_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <PrefsDelete200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_delete_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## tasks_follow

> String tasks_follow(task_id)

Follow one task live — the whole record now, then again on every move.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 

begin
  # Follow one task live — the whole record now, then again on every move.
  result = api_instance.tasks_follow(task_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_follow: #{e}"
end
```

#### Using the tasks_follow_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> tasks_follow_with_http_info(task_id)

```ruby
begin
  # Follow one task live — the whole record now, then again on every move.
  data, status_code, headers = api_instance.tasks_follow_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_follow_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream, application/json


## tasks_follow_up

> <InlineObject2> tasks_follow_up(task_id, tasks_follow_up_request)

Follow up an ended task in the same task — it runs again with these words.

A done, failed or stopped task is reopened (events agent-task.js v6): the exchange it ended on moves to `turns`, `ask` holds the new words, and it runs on its own approvals with a fresh step and time budget, its model reading the earlier turns as the conversation. A task still running, waiting or paused answers 409 — steer, answer or resume it instead. A gateway from before this route answers 404 `no such task route`. 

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 
tasks_follow_up_request = ChatPanel::TasksFollowUpRequest.new({text: 'text_example'}) # TasksFollowUpRequest | 

begin
  # Follow up an ended task in the same task — it runs again with these words.
  result = api_instance.tasks_follow_up(task_id, tasks_follow_up_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_follow_up: #{e}"
end
```

#### Using the tasks_follow_up_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_follow_up_with_http_info(task_id, tasks_follow_up_request)

```ruby
begin
  # Follow up an ended task in the same task — it runs again with these words.
  data, status_code, headers = api_instance.tasks_follow_up_with_http_info(task_id, tasks_follow_up_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_follow_up_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |
| **tasks_follow_up_request** | [**TasksFollowUpRequest**](TasksFollowUpRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_get

> <TasksGet200Response> tasks_get(task_id)

One task — the whole record — goal, step log, what it waits on, its result — and its list row.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 

begin
  # One task — the whole record — goal, step log, what it waits on, its result — and its list row.
  result = api_instance.tasks_get(task_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_get: #{e}"
end
```

#### Using the tasks_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TasksGet200Response>, Integer, Hash)> tasks_get_with_http_info(task_id)

```ruby
begin
  # One task — the whole record — goal, step log, what it waits on, its result — and its list row.
  data, status_code, headers = api_instance.tasks_get_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TasksGet200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |

### Return type

[**TasksGet200Response**](TasksGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## tasks_list

> <TasksList200Response> tasks_list(opts)

Agent tasks, newest first, as list rows — no goal, no log.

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

api_instance = ChatPanel::TasksApi.new
opts = {
  limit: 56 # Integer | 
}

begin
  # Agent tasks, newest first, as list rows — no goal, no log.
  result = api_instance.tasks_list(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_list: #{e}"
end
```

#### Using the tasks_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TasksList200Response>, Integer, Hash)> tasks_list_with_http_info(opts)

```ruby
begin
  # Agent tasks, newest first, as list rows — no goal, no log.
  data, status_code, headers = api_instance.tasks_list_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TasksList200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_list_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **limit** | **Integer** |  | [optional][default to 50] |

### Return type

[**TasksList200Response**](TasksList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## tasks_open_browser

> <TasksOpenBrowser200Response> tasks_open_browser(opts)

Open the tasks' own browser on this screen, to sign in to sites.

Starts the gateway's separate Chrome profile SHOWN (not headless) on `url`, or a blank page, so the person signs in to the sites tasks will use; the cookies stay in that profile. No task is needed. A running task's tab is kept and reopened where it was. Local only: it acts on this computer's screen. `url` must be an http(s) address, as a task's own browser_open. 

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

api_instance = ChatPanel::TasksApi.new
opts = {
  tasks_open_browser_request: ChatPanel::TasksOpenBrowserRequest.new # TasksOpenBrowserRequest | 
}

begin
  # Open the tasks' own browser on this screen, to sign in to sites.
  result = api_instance.tasks_open_browser(opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_open_browser: #{e}"
end
```

#### Using the tasks_open_browser_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<TasksOpenBrowser200Response>, Integer, Hash)> tasks_open_browser_with_http_info(opts)

```ruby
begin
  # Open the tasks' own browser on this screen, to sign in to sites.
  data, status_code, headers = api_instance.tasks_open_browser_with_http_info(opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <TasksOpenBrowser200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_open_browser_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tasks_open_browser_request** | [**TasksOpenBrowserRequest**](TasksOpenBrowserRequest.md) |  | [optional] |

### Return type

[**TasksOpenBrowser200Response**](TasksOpenBrowser200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_resume

> <InlineObject2> tasks_resume(task_id, tasks_resume_request)

Let a paused task go on, optionally with more budget.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 
tasks_resume_request = ChatPanel::TasksResumeRequest.new # TasksResumeRequest | 

begin
  # Let a paused task go on, optionally with more budget.
  result = api_instance.tasks_resume(task_id, tasks_resume_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_resume: #{e}"
end
```

#### Using the tasks_resume_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_resume_with_http_info(task_id, tasks_resume_request)

```ruby
begin
  # Let a paused task go on, optionally with more budget.
  data, status_code, headers = api_instance.tasks_resume_with_http_info(task_id, tasks_resume_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_resume_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |
| **tasks_resume_request** | [**TasksResumeRequest**](TasksResumeRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_screen

> File tasks_screen(task_id)

Watch — a picture of the task's browser tab now.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 

begin
  # Watch — a picture of the task's browser tab now.
  result = api_instance.tasks_screen(task_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_screen: #{e}"
end
```

#### Using the tasks_screen_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(File, Integer, Hash)> tasks_screen_with_http_info(task_id)

```ruby
begin
  # Watch — a picture of the task's browser tab now.
  data, status_code, headers = api_instance.tasks_screen_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => File
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_screen_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |

### Return type

**File**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: image/jpeg, application/json


## tasks_set_approvals

> <InlineObject2> tasks_set_approvals(task_id, tasks_set_approvals_request)

Change who says yes to the task's commits — ask, auto or never — read at its next commit.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 
tasks_set_approvals_request = ChatPanel::TasksSetApprovalsRequest.new({mode: ChatPanel::TaskApprovals::ASK}) # TasksSetApprovalsRequest | 

begin
  # Change who says yes to the task's commits — ask, auto or never — read at its next commit.
  result = api_instance.tasks_set_approvals(task_id, tasks_set_approvals_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_set_approvals: #{e}"
end
```

#### Using the tasks_set_approvals_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_set_approvals_with_http_info(task_id, tasks_set_approvals_request)

```ruby
begin
  # Change who says yes to the task's commits — ask, auto or never — read at its next commit.
  data, status_code, headers = api_instance.tasks_set_approvals_with_http_info(task_id, tasks_set_approvals_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_set_approvals_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |
| **tasks_set_approvals_request** | [**TasksSetApprovalsRequest**](TasksSetApprovalsRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_show

> <InlineObject2> tasks_show(tasks_show_request)

Show a task's browser window on this computer — never from another device.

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

api_instance = ChatPanel::TasksApi.new
tasks_show_request = ChatPanel::TasksShowRequest.new({id: 'id_example'}) # TasksShowRequest | 

begin
  # Show a task's browser window on this computer — never from another device.
  result = api_instance.tasks_show(tasks_show_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_show: #{e}"
end
```

#### Using the tasks_show_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_show_with_http_info(tasks_show_request)

```ruby
begin
  # Show a task's browser window on this computer — never from another device.
  data, status_code, headers = api_instance.tasks_show_with_http_info(tasks_show_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_show_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tasks_show_request** | [**TasksShowRequest**](TasksShowRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_steer

> <InlineObject2> tasks_steer(task_id, tasks_steer_request)

Tell a task something while it runs; it reads it at its next step.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 
tasks_steer_request = ChatPanel::TasksSteerRequest.new({text: 'text_example'}) # TasksSteerRequest | 

begin
  # Tell a task something while it runs; it reads it at its next step.
  result = api_instance.tasks_steer(task_id, tasks_steer_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_steer: #{e}"
end
```

#### Using the tasks_steer_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_steer_with_http_info(task_id, tasks_steer_request)

```ruby
begin
  # Tell a task something while it runs; it reads it at its next step.
  data, status_code, headers = api_instance.tasks_steer_with_http_info(task_id, tasks_steer_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_steer_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |
| **tasks_steer_request** | [**TasksSteerRequest**](TasksSteerRequest.md) |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## tasks_stop

> <InlineObject2> tasks_stop(task_id)

Stop a task, in any state that is not already final.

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

api_instance = ChatPanel::TasksApi.new
task_id = 'task_id_example' # String | 

begin
  # Stop a task, in any state that is not already final.
  result = api_instance.tasks_stop(task_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_stop: #{e}"
end
```

#### Using the tasks_stop_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject2>, Integer, Hash)> tasks_stop_with_http_info(task_id)

```ruby
begin
  # Stop a task, in any state that is not already final.
  data, status_code, headers = api_instance.tasks_stop_with_http_info(task_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject2>
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_stop_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **task_id** | **String** |  |  |

### Return type

[**InlineObject2**](InlineObject2.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## tasks_stream

> String tasks_stream

Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.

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

api_instance = ChatPanel::TasksApi.new

begin
  # Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.
  result = api_instance.tasks_stream
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_stream: #{e}"
end
```

#### Using the tasks_stream_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(String, Integer, Hash)> tasks_stream_with_http_info

```ruby
begin
  # Task changes, pushed — `hello` once, then a `task` notice whenever one is created, moves or is removed, and `text` while a task's model writes.
  data, status_code, headers = api_instance.tasks_stream_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => String
rescue ChatPanel::ApiError => e
  puts "Error when calling TasksApi->tasks_stream_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream, application/json

