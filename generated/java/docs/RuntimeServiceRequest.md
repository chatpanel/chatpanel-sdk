

# RuntimeServiceRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**action** | [**ActionEnum**](#ActionEnum) |  |  [optional] |
|**model** | **String** | With &#x60;action: model&#x60; or &#x60;delete-model&#x60; — a catalogue id or a Hugging Face owner/name (a GGUF as owner/repo:QUANT). |  [optional] |
|**force** | **Boolean** | With &#x60;action: start&#x60; (gateway 0.74+) — start a native model past the live-memory check (&#x60;GET /v1/runtime/plan&#x60;). |  [optional] |



## Enum: ActionEnum

| Name | Value |
|---- | -----|
| START | &quot;start&quot; |
| STOP | &quot;stop&quot; |
| MODEL | &quot;model&quot; |
| TUNE | &quot;tune&quot; |
| PROFILE | &quot;profile&quot; |
| PULL | &quot;pull&quot; |
| CANCEL | &quot;cancel&quot; |
| INSTALL | &quot;install&quot; |
| UPDATE | &quot;update&quot; |
| BUILD | &quot;build&quot; |
| REMOVE | &quot;remove&quot; |
| DELETE_MODEL | &quot;delete-model&quot; |



