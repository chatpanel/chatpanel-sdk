
# KbGraphRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **node** | **kotlin.String** | A name, a defined term, a section or a topic — or a passage id as a search prints it (&#x60;d3f2a1b4c5d6#12&#x60;). |  |
| **to** | **kotlin.String** | A second node: the path from &#x60;node&#x60; to it. |  [optional] |
| **query** | **kotlin.String** | The question the walk is for (since 0.149.0): &#x60;passages&#x60; and &#x60;next&#x60; are ranked toward it. |  [optional] |
| **hops** | **kotlin.Int** |  |  [optional] |
| **kinds** | [**inline**](#kotlin.collections.List&lt;Kinds&gt;) |  |  [optional] |
| **limit** | **kotlin.Int** |  |  [optional] |


<a id="kotlin.collections.List<Kinds>"></a>
## Enum: kinds
| Name | Value |
| ---- | ----- |
| kinds | doc, section, entity, topic, note, chunk |



