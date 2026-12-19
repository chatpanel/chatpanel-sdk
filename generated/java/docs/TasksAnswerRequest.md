

# TasksAnswerRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**needId** | **String** |  |  |
|**choice** | [**ChoiceEnum**](#ChoiceEnum) |  |  |
|**text** | **String** |  |  [optional] |
|**via** | [**ViaEnum**](#ViaEnum) | The answer came from a chat app; see above. |  [optional] |



## Enum: ChoiceEnum

| Name | Value |
|---- | -----|
| DONE | &quot;done&quot; |
| SKIP | &quot;skip&quot; |
| ALLOW | &quot;allow&quot; |
| DENY | &quot;deny&quot; |
| REPLY | &quot;reply&quot; |
| STOP | &quot;stop&quot; |



## Enum: ViaEnum

| Name | Value |
|---- | -----|
| CHANNEL | &quot;channel&quot; |



