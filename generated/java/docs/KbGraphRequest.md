

# KbGraphRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**node** | **String** | A name, a defined term, a section or a topic — or a passage id as a search prints it (&#x60;d3f2a1b4c5d6#12&#x60;). |  |
|**to** | **String** | A second node: the path from &#x60;node&#x60; to it. |  [optional] |
|**query** | **String** | The question the walk is for (since 0.149.0): &#x60;passages&#x60; and &#x60;next&#x60; are ranked toward it. |  [optional] |
|**hops** | **Integer** |  |  [optional] |
|**kinds** | [**List&lt;KindsEnum&gt;**](#List&lt;KindsEnum&gt;) |  |  [optional] |
|**limit** | **Integer** |  |  [optional] |



## Enum: List&lt;KindsEnum&gt;

| Name | Value |
|---- | -----|
| DOC | &quot;doc&quot; |
| SECTION | &quot;section&quot; |
| ENTITY | &quot;entity&quot; |
| TOPIC | &quot;topic&quot; |
| NOTE | &quot;note&quot; |
| CHUNK | &quot;chunk&quot; |



