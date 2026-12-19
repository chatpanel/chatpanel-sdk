

# Routine


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**title** | **String** |  |  |
|**goal** | **String** | Only when one routine is read (routines.get). |  [optional] |
|**schedule** | [**Schedule**](Schedule.md) |  |  |
|**when** | **String** | The schedule in words |  |
|**enabled** | **Boolean** |  |  |
|**nextAt** | **Long** |  |  [optional] |
|**approvals** | **TaskApprovals** |  |  |
|**model** | **String** |  |  [optional] |
|**budget** | [**RoutineBudget**](RoutineBudget.md) |  |  [optional] |
|**onMissed** | [**OnMissedEnum**](#OnMissedEnum) |  |  [optional] |
|**runs** | **Integer** |  |  |
|**lastAt** | **Long** |  |  [optional] |
|**lastTaskId** | **String** |  |  [optional] |
|**note** | **String** | Why the last occurrence did not run; empty when it did. |  [optional] |
|**createdAt** | **Long** |  |  [optional] |
|**updatedAt** | **Long** |  |  [optional] |



## Enum: OnMissedEnum

| Name | Value |
|---- | -----|
| SKIP | &quot;skip&quot; |
| RUN_ONCE | &quot;runOnce&quot; |
| RUN_ALL | &quot;runAll&quot; |



