
# RoutineCreate

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **goal** | **kotlin.String** | The person&#39;s own words — each run&#39;s goal. |  |
| **schedule** | [**Schedule**](Schedule.md) |  |  |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  |  [optional] |
| **model** | **kotlin.String** | The model each run uses; absent means the gateway&#39;s tasks.model. |  [optional] |
| **onMissed** | [**inline**](#OnMissed) |  |  [optional] |
| **budget** | [**TasksFollowUpRequestBudget**](TasksFollowUpRequestBudget.md) |  |  [optional] |


<a id="OnMissed"></a>
## Enum: onMissed
| Name | Value |
| ---- | ----- |
| onMissed | skip, runOnce, runAll |



