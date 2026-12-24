

# KbExtractResultCasesInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**_case** | **String** |  |  |
|**state** | [**StateEnum**](#StateEnum) |  |  |
|**passages** | **List&lt;String&gt;** | With no &#x60;model&#x60;: the passages that name this case and answer the field. Empty with &#x60;general&#x60;: only rules for all cases were found. |  [optional] |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| FOUND | &quot;found&quot; |
| GENERAL | &quot;general&quot; |
| RULE | &quot;rule&quot; |
| NOT_STATED | &quot;not_stated&quot; |
| NOT_REACHED | &quot;not_reached&quot; |
| ERROR | &quot;error&quot; |
| EVIDENCE | &quot;evidence&quot; |
| WEAK | &quot;weak&quot; |
| NO_EVIDENCE | &quot;no_evidence&quot; |



