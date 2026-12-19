
# TaskCreate

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **goal** | **kotlin.String** | The person&#39;s own words. |  |
| **model** | **kotlin.String** | The model to run it with; absent means the gateway&#39;s tasks.model. |  [optional] |
| **from** | [**inline**](#From) |  |  [optional] |
| **approvals** | [**TaskApprovals**](TaskApprovals.md) |  |  [optional] |
| **browser** | [**TaskBrowser**](TaskBrowser.md) |  |  [optional] |
| **budget** | [**TaskCreateBudget**](TaskCreateBudget.md) |  |  [optional] |


<a id="From"></a>
## Enum: from
| Name | Value |
| ---- | ----- |
| from | panel, desktop, cli, channel, schedule, mcp |



