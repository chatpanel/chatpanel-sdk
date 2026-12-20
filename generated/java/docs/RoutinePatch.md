

# RoutinePatch


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**goal** | **String** |  |  [optional] |
|**schedule** | [**Schedule**](Schedule.md) |  |  [optional] |
|**approvals** | **TaskApprovals** |  |  [optional] |
|**model** | **String** |  |  [optional] |
|**onMissed** | [**OnMissedEnum**](#OnMissedEnum) |  |  [optional] |
|**enabled** | **Boolean** |  |  [optional] |
|**budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  |  [optional] |



## Enum: OnMissedEnum

| Name | Value |
|---- | -----|
| SKIP | &quot;skip&quot; |
| RUN_ONCE | &quot;runOnce&quot; |
| RUN_ALL | &quot;runAll&quot; |



