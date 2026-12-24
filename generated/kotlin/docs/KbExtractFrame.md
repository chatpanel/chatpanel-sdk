
# KbExtractFrame

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **type** | [**inline**](#Type) |  |  |
| **at** | [**inline**](#At) | On a &#x60;step&#x60;: it begins, or it is over. |  [optional] |
| **title** | **kotlin.String** | On a &#x60;step&#x60;: the field&#39;s name. |  [optional] |
| **&#x60;field&#x60;** | [**KbExtractFrameField**](KbExtractFrameField.md) |  |  [optional] |
| **step** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any?&gt;**](kotlin.Any.md) | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. |  [optional] |
| **report** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any?&gt;**](kotlin.Any.md) | On &#x60;done&#x60;. |  [optional] |
| **reach** | [**KbReach**](KbReach.md) |  |  [optional] |
| **next** | **kotlin.collections.List&lt;kotlin.String&gt;** | On &#x60;done&#x60;: the fields not reached. |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |
| **error** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any?&gt;**](kotlin.Any.md) | On &#x60;error&#x60;: &#x60;message&#x60;. |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | step, field, done, error |


<a id="At"></a>
## Enum: at
| Name | Value |
| ---- | ----- |
| at | start, end |



