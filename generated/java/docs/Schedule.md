

# Schedule

When — wall clock, in the gateway's local time. `once` takes `at`; `interval` `everyMs`; `daily` `hour`, `minute` and `weekdaysOnly`; `weekly` also `weekday` (Sunday = 0); `cron` a five-field `expr`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) |  |  |
|**at** | **Long** |  |  [optional] |
|**everyMs** | **Integer** |  |  [optional] |
|**hour** | **Integer** |  |  [optional] |
|**minute** | **Integer** |  |  [optional] |
|**weekday** | **Integer** |  |  [optional] |
|**weekdaysOnly** | **Boolean** |  |  [optional] |
|**expr** | **String** |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| ONCE | &quot;once&quot; |
| INTERVAL | &quot;interval&quot; |
| DAILY | &quot;daily&quot; |
| WEEKLY | &quot;weekly&quot; |
| CRON | &quot;cron&quot; |



