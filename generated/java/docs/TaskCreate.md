

# TaskCreate


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**goal** | **String** | The person&#39;s own words. |  |
|**model** | **String** | The model to run it with; absent means the gateway&#39;s tasks.model. |  [optional] |
|**from** | [**FromEnum**](#FromEnum) |  |  [optional] |
|**approvals** | **TaskApprovals** |  |  [optional] |
|**browser** | **TaskBrowser** |  |  [optional] |
|**budget** | [**TaskCreateBudget**](TaskCreateBudget.md) |  |  [optional] |



## Enum: FromEnum

| Name | Value |
|---- | -----|
| PANEL | &quot;panel&quot; |
| DESKTOP | &quot;desktop&quot; |
| CLI | &quot;cli&quot; |
| CHANNEL | &quot;channel&quot; |
| SCHEDULE | &quot;schedule&quot; |
| MCP | &quot;mcp&quot; |



