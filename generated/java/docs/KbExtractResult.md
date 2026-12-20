

# KbExtractResult


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**title** | **String** |  |  |
|**state** | [**StateEnum**](#StateEnum) |  |  |
|**values** | [**List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
|**rejected** | [**List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
|**passages** | [**List&lt;KbExtractCite&gt;**](KbExtractCite.md) |  |  |
|**error** | **String** |  |  [optional] |
|**sameAs** | **String** | Answered by this field&#39;s lookup. |  [optional] |
|**needs** | [**List&lt;KbNeed&gt;**](KbNeed.md) |  |  [optional] |
|**cases** | [**List&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. |  [optional] |
|**more** | **Boolean** | Its passages or its time ran out while they were still giving values: there may be more than these. |  [optional] |
|**trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  |  |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| FOUND | &quot;found&quot; |
| CONFLICT | &quot;conflict&quot; |
| NOT_STATED | &quot;not_stated&quot; |
| NO_EVIDENCE | &quot;no_evidence&quot; |
| NOT_REACHED | &quot;not_reached&quot; |
| ERROR | &quot;error&quot; |
| EVIDENCE | &quot;evidence&quot; |
| WEAK | &quot;weak&quot; |



