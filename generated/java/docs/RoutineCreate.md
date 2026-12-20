

# RoutineCreate


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**goal** | **String** | The person&#39;s own words — each run&#39;s goal. |  |
|**schedule** | [**Schedule**](Schedule.md) |  |  |
|**approvals** | **TaskApprovals** |  |  [optional] |
|**model** | **String** | The model each run uses; absent means the gateway&#39;s tasks.model. |  [optional] |
|**onMissed** | [**OnMissedEnum**](#OnMissedEnum) |  |  [optional] |
|**budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  |  [optional] |



## Enum: OnMissedEnum

| Name | Value |
|---- | -----|
| SKIP | &quot;skip&quot; |
| RUN_ONCE | &quot;runOnce&quot; |
| RUN_ALL | &quot;runAll&quot; |



