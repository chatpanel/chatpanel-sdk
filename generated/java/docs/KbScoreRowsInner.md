

# KbScoreRowsInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**result** | [**ResultEnum**](#ResultEnum) |  |  |
|**missing** | **List&lt;Map&lt;String, Object&gt;&gt;** | &#x60;{ value, lost, why?, rank? }&#x60; for each value not given. |  [optional] |
|**wrong** | **List&lt;Object&gt;** | Values given that are not among the known ones. |  [optional] |



## Enum: ResultEnum

| Name | Value |
|---- | -----|
| RIGHT | &quot;right&quot; |
| PARTIAL | &quot;partial&quot; |
| WRONG | &quot;wrong&quot; |
| MISSED | &quot;missed&quot; |
| INVENTED | &quot;invented&quot; |
| ERROR | &quot;error&quot; |
| NOT_RUN | &quot;not_run&quot; |



