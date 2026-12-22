# ChatPanel::ContextsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
| ------ | ------------ | ----------- |
| [**contexts_create**](ContextsApi.md#contexts_create) | **POST** /v1/contexts | Make a context. |
| [**contexts_edit**](ContextsApi.md#contexts_edit) | **PATCH** /v1/contexts/{contextId} | Rename a context, or change its colour, what it is about or its keywords. |
| [**contexts_get**](ContextsApi.md#contexts_get) | **GET** /v1/contexts/{contextId} | A context and what it holds — each item by id, kind and title, never its body. |
| [**contexts_items**](ContextsApi.md#contexts_items) | **POST** /v1/contexts/{contextId}/items | Put chats, notes or meetings in a context, or take them out — the items themselves are untouched. |
| [**contexts_list**](ContextsApi.md#contexts_list) | **GET** /v1/contexts | The person&#39;s contexts — what their chats, notes and meetings are about — with what each holds. |
| [**contexts_people**](ContextsApi.md#contexts_people) | **POST** /v1/contexts/{contextId}/people | Share a context with people or groups by role, or take them off (null). Needs the manage role. |
| [**contexts_remove**](ContextsApi.md#contexts_remove) | **DELETE** /v1/contexts/{contextId} | Delete a context. Its chats, notes and meetings stay. |
| [**contexts_resources**](ContextsApi.md#contexts_resources) | **POST** /v1/contexts/{contextId}/resources | Add or take out members and refs in one typed list — the industry&#39;s &#x60;resources&#x60; (a Copilot Space&#39;s, an Anthropic session&#39;s). |
| [**contexts_scope**](ContextsApi.md#contexts_scope) | **GET** /v1/contexts/{contextId}/scope | What a turn inside a context searches (its item ids) and the one line it is told. |
| [**contexts_suggest**](ContextsApi.md#contexts_suggest) | **POST** /v1/contexts/suggest | Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself. |
| [**contexts_turn**](ContextsApi.md#contexts_turn) | **GET** /v1/contexts/turn | What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders&#39; instructions, the knowledge bases its refs bring, the tools it narrows to. |


## contexts_create

> <InlineObject> contexts_create(context_edit)

Make a context.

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

api_instance = ChatPanel::ContextsApi.new
context_edit = ChatPanel::ContextEdit.new # ContextEdit | 

begin
  # Make a context.
  result = api_instance.contexts_create(context_edit)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_create: #{e}"
end
```

#### Using the contexts_create_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject>, Integer, Hash)> contexts_create_with_http_info(context_edit)

```ruby
begin
  # Make a context.
  data, status_code, headers = api_instance.contexts_create_with_http_info(context_edit)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_create_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_edit** | [**ContextEdit**](ContextEdit.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_edit

> <InlineObject> contexts_edit(context_id, context_edit)

Rename a context, or change its colour, what it is about or its keywords.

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 
context_edit = ChatPanel::ContextEdit.new # ContextEdit | 

begin
  # Rename a context, or change its colour, what it is about or its keywords.
  result = api_instance.contexts_edit(context_id, context_edit)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_edit: #{e}"
end
```

#### Using the contexts_edit_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject>, Integer, Hash)> contexts_edit_with_http_info(context_id, context_edit)

```ruby
begin
  # Rename a context, or change its colour, what it is about or its keywords.
  data, status_code, headers = api_instance.contexts_edit_with_http_info(context_id, context_edit)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_edit_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |
| **context_edit** | [**ContextEdit**](ContextEdit.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_get

> <ContextsGet200Response> contexts_get(context_id)

A context and what it holds — each item by id, kind and title, never its body.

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 

begin
  # A context and what it holds — each item by id, kind and title, never its body.
  result = api_instance.contexts_get(context_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_get: #{e}"
end
```

#### Using the contexts_get_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsGet200Response>, Integer, Hash)> contexts_get_with_http_info(context_id)

```ruby
begin
  # A context and what it holds — each item by id, kind and title, never its body.
  data, status_code, headers = api_instance.contexts_get_with_http_info(context_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsGet200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_get_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |

### Return type

[**ContextsGet200Response**](ContextsGet200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## contexts_items

> <InlineObject> contexts_items(context_id, contexts_items_request)

Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.

One write to the context, never to the items; each item keeps its own clock there, so two devices filing at once both count. 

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 
contexts_items_request = ChatPanel::ContextsItemsRequest.new # ContextsItemsRequest | 

begin
  # Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
  result = api_instance.contexts_items(context_id, contexts_items_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_items: #{e}"
end
```

#### Using the contexts_items_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject>, Integer, Hash)> contexts_items_with_http_info(context_id, contexts_items_request)

```ruby
begin
  # Put chats, notes or meetings in a context, or take them out — the items themselves are untouched.
  data, status_code, headers = api_instance.contexts_items_with_http_info(context_id, contexts_items_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_items_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |
| **contexts_items_request** | [**ContextsItemsRequest**](ContextsItemsRequest.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_list

> <ContextsList200Response> contexts_list

The person's contexts — what their chats, notes and meetings are about — with what each holds.

A context groups chats, notes and meetings across kinds (\"Product launch\", \"Kitchen remodel\"). It is a record in the library every client syncs, so one made here appears in the panel, the desktop and the phones on their next pull. Busiest first. 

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

api_instance = ChatPanel::ContextsApi.new

begin
  # The person's contexts — what their chats, notes and meetings are about — with what each holds.
  result = api_instance.contexts_list
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_list: #{e}"
end
```

#### Using the contexts_list_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsList200Response>, Integer, Hash)> contexts_list_with_http_info

```ruby
begin
  # The person's contexts — what their chats, notes and meetings are about — with what each holds.
  data, status_code, headers = api_instance.contexts_list_with_http_info
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsList200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_list_with_http_info: #{e}"
end
```

### Parameters

This endpoint does not need any parameter.

### Return type

[**ContextsList200Response**](ContextsList200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## contexts_people

> <InlineObject> contexts_people(context_id, request_body)

Share a context with people or groups by role, or take them off (null). Needs the manage role.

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 
request_body = { key: 'viewer'} # Hash<String, String> | 

begin
  # Share a context with people or groups by role, or take them off (null). Needs the manage role.
  result = api_instance.contexts_people(context_id, request_body)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_people: #{e}"
end
```

#### Using the contexts_people_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject>, Integer, Hash)> contexts_people_with_http_info(context_id, request_body)

```ruby
begin
  # Share a context with people or groups by role, or take them off (null). Needs the manage role.
  data, status_code, headers = api_instance.contexts_people_with_http_info(context_id, request_body)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_people_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |
| **request_body** | [**Hash&lt;String, String&gt;**](String.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_remove

> <ContextsRemove200Response> contexts_remove(context_id)

Delete a context. Its chats, notes and meetings stay.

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 

begin
  # Delete a context. Its chats, notes and meetings stay.
  result = api_instance.contexts_remove(context_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_remove: #{e}"
end
```

#### Using the contexts_remove_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsRemove200Response>, Integer, Hash)> contexts_remove_with_http_info(context_id)

```ruby
begin
  # Delete a context. Its chats, notes and meetings stay.
  data, status_code, headers = api_instance.contexts_remove_with_http_info(context_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsRemove200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_remove_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |

### Return type

[**ContextsRemove200Response**](ContextsRemove200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## contexts_resources

> <InlineObject> contexts_resources(context_id, contexts_resources_request)

Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).

A string `chat:`/`note:`/`meeting:`/`brief:` is a member; `kb:`, `folder:`, `gw:`, `copilot-space:`, `vector-store:`, `file-search-store:`, `notebook:`, `bedrock:` or `mcp-resource:` is a ref, by reference — or `{ type, id, name, noAccess }`. Needs the edit role. Each item keeps its own clock, so two devices editing at once both count. 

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 
contexts_resources_request = ChatPanel::ContextsResourcesRequest.new # ContextsResourcesRequest | 

begin
  # Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).
  result = api_instance.contexts_resources(context_id, contexts_resources_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_resources: #{e}"
end
```

#### Using the contexts_resources_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<InlineObject>, Integer, Hash)> contexts_resources_with_http_info(context_id, contexts_resources_request)

```ruby
begin
  # Add or take out members and refs in one typed list — the industry's `resources` (a Copilot Space's, an Anthropic session's).
  data, status_code, headers = api_instance.contexts_resources_with_http_info(context_id, contexts_resources_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <InlineObject>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_resources_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |
| **contexts_resources_request** | [**ContextsResourcesRequest**](ContextsResourcesRequest.md) |  |  |

### Return type

[**InlineObject**](InlineObject.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_scope

> <ContextsScope200Response> contexts_scope(context_id)

What a turn inside a context searches (its item ids) and the one line it is told.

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

api_instance = ChatPanel::ContextsApi.new
context_id = 'context_id_example' # String | 

begin
  # What a turn inside a context searches (its item ids) and the one line it is told.
  result = api_instance.contexts_scope(context_id)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_scope: #{e}"
end
```

#### Using the contexts_scope_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsScope200Response>, Integer, Hash)> contexts_scope_with_http_info(context_id)

```ruby
begin
  # What a turn inside a context searches (its item ids) and the one line it is told.
  data, status_code, headers = api_instance.contexts_scope_with_http_info(context_id)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsScope200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_scope_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **context_id** | **String** |  |  |

### Return type

[**ContextsScope200Response**](ContextsScope200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json


## contexts_suggest

> <ContextsSuggest200Response> contexts_suggest(contexts_suggest_request)

Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.

By words — the item's title and text against each context's name, keywords and what it already holds. Pass an item's `id`, or a `title` and `text` for something not saved yet. 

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

api_instance = ChatPanel::ContextsApi.new
contexts_suggest_request = ChatPanel::ContextsSuggestRequest.new # ContextsSuggestRequest | 

begin
  # Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
  result = api_instance.contexts_suggest(contexts_suggest_request)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_suggest: #{e}"
end
```

#### Using the contexts_suggest_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsSuggest200Response>, Integer, Hash)> contexts_suggest_with_http_info(contexts_suggest_request)

```ruby
begin
  # Which contexts a chat, note or meeting probably belongs to — a suggestion, never filed by itself.
  data, status_code, headers = api_instance.contexts_suggest_with_http_info(contexts_suggest_request)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsSuggest200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_suggest_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **contexts_suggest_request** | [**ContextsSuggestRequest**](ContextsSuggestRequest.md) |  |  |

### Return type

[**ContextsSuggest200Response**](ContextsSuggest200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json


## contexts_turn

> <ContextsTurn200Response> contexts_turn(chat, opts)

What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.

For a client that holds no records of its own (a CLI, a phone, an eval): the binders `chat` is filed in and those `named`, only the ones the caller may use. `turn` is null when the chat is in none. 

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

api_instance = ChatPanel::ContextsApi.new
chat = 'chat_example' # String | The chat's id (`chat:<id>` or the bare id).
opts = {
  named: 'named_example', # String | Binder (context) ids put on this turn, comma-separated.
  closed: 'closed_example' # String | Folder refs (`folder:<id>`, comma-separated) the caller cannot open on its machine — left out of `folders` and named on the line as out of reach; `*` (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking.
}

begin
  # What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.
  result = api_instance.contexts_turn(chat, opts)
  p result
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_turn: #{e}"
end
```

#### Using the contexts_turn_with_http_info variant

This returns an Array which contains the response data, status code and headers.

> <Array(<ContextsTurn200Response>, Integer, Hash)> contexts_turn_with_http_info(chat, opts)

```ruby
begin
  # What a chat turn inside its binders is given — the members to search first and only, a hint line, the binders' instructions, the knowledge bases its refs bring, the tools it narrows to.
  data, status_code, headers = api_instance.contexts_turn_with_http_info(chat, opts)
  p status_code # => 2xx
  p headers # => { ... }
  p data # => <ContextsTurn200Response>
rescue ChatPanel::ApiError => e
  puts "Error when calling ContextsApi->contexts_turn_with_http_info: #{e}"
end
```

### Parameters

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **chat** | **String** | The chat&#39;s id (&#x60;chat:&lt;id&gt;&#x60; or the bare id). |  |
| **named** | **String** | Binder (context) ids put on this turn, comma-separated. | [optional] |
| **closed** | **String** | Folder refs (&#x60;folder:&lt;id&gt;&#x60;, comma-separated) the caller cannot open on its machine — left out of &#x60;folders&#x60; and named on the line as out of reach; &#x60;*&#x60; (since 0.230.8) for every folder, from a surface that opens none (a phone, a channel). A knowledge base no longer on this gateway is out of reach without asking. | [optional] |

### Return type

[**ContextsTurn200Response**](ContextsTurn200Response.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

