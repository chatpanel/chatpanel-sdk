

# KbExtractFrame

One frame of a streamed extraction.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) |  |  |
|**at** | [**AtEnum**](#AtEnum) | On a &#x60;step&#x60;: it begins, or it is over. |  [optional] |
|**title** | **String** | On a &#x60;step&#x60;: the field&#39;s name. |  [optional] |
|**field** | [**KbExtractFrameField**](KbExtractFrameField.md) |  |  [optional] |
|**step** | **Map&lt;String, Object&gt;** | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. |  [optional] |
|**report** | **Map&lt;String, Object&gt;** | On &#x60;done&#x60;. |  [optional] |
|**reach** | [**KbReach**](KbReach.md) |  |  [optional] |
|**next** | **List&lt;String&gt;** | On &#x60;done&#x60;: the fields not reached. |  [optional] |
|**model** | **String** |  |  [optional] |
|**error** | **Map&lt;String, Object&gt;** | On &#x60;error&#x60;: &#x60;message&#x60;. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| STEP | &quot;step&quot; |
| FIELD | &quot;field&quot; |
| DONE | &quot;done&quot; |
| ERROR | &quot;error&quot; |



## Enum: AtEnum

| Name | Value |
|---- | -----|
| START | &quot;start&quot; |
| END | &quot;end&quot; |



