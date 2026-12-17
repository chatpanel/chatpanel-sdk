

# VideoProgress


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**stage** | [**StageEnum**](#StageEnum) |  |  [optional] |
|**seconds** | **BigDecimal** | Seconds of the recording heard so far. |  [optional] |
|**of** | **BigDecimal** | Its length in seconds, once known. |  [optional] |
|**left** | **BigDecimal** | About how many seconds of work are left. |  [optional] |



## Enum: StageEnum

| Name | Value |
|---- | -----|
| WAITING | &quot;waiting&quot; |
| FETCHING | &quot;fetching&quot; |
| LOADING | &quot;loading&quot; |
| TRANSCRIBING | &quot;transcribing&quot; |



