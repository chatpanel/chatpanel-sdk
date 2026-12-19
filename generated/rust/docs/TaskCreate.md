# TaskCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **String** | The person's own words. | 
**model** | Option<**String**> | The model to run it with; absent means the gateway's tasks.model. | [optional]
**from** | Option<**From**> |  (enum: panel, desktop, cli, channel, schedule, mcp) | [optional][default to Panel]
**approvals** | Option<[**models::TaskApprovals**](TaskApprovals.md)> |  | [optional]
**browser** | Option<[**models::TaskBrowser**](TaskBrowser.md)> |  | [optional]
**budget** | Option<[**models::TaskCreateBudget**](TaskCreateBudget.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


