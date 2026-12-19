
# Routine

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  |
| **schedule** | [**Schedule**](Schedule.md) |  |  |
| **&#x60;when&#x60;** | **kotlin.String** | The schedule in words |  |
| **enabled** | **kotlin.Boolean** |  |  |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  |  |
| **runs** | **kotlin.Int** |  |  |
| **goal** | **kotlin.String** | Only when one routine is read (routines.get). |  [optional] |
| **nextAt** | **kotlin.Long** |  |  [optional] |
| **model** | **kotlin.String** |  |  [optional] |
| **budget** | [**RoutineBudget**](RoutineBudget.md) |  |  [optional] |
| **onMissed** | [**inline**](#OnMissed) |  |  [optional] |
| **lastAt** | **kotlin.Long** |  |  [optional] |
| **lastTaskId** | **kotlin.String** |  |  [optional] |
| **note** | **kotlin.String** | Why the last occurrence did not run; empty when it did. |  [optional] |
| **createdAt** | **kotlin.Long** |  |  [optional] |
| **updatedAt** | **kotlin.Long** |  |  [optional] |


<a id="OnMissed"></a>
## Enum: onMissed
| Name | Value |
| ---- | ----- |
| onMissed | skip, runOnce, runAll |



