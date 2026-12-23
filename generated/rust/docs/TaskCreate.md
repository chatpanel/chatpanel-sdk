# TaskCreate

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**goal** | **String** | The person's own words. | 
**model** | Option<**String**> | The model to run it with; absent means the gateway's tasks.model. | [optional]
**from** | Option<**From**> |  (enum: panel, desktop, cli, channel, schedule, mcp) | [optional][default to Panel]
**approvals** | Option<[**models::TaskApprovals**](TaskApprovals.md)> |  | [optional]
**browser** | Option<[**models::TaskBrowser**](TaskBrowser.md)> |  | [optional]
**sources** | Option<**String**> | Whose material the whole task answers from, since gateway 0.247.0 (`takes` lists `sources`): `mine-only` closes every route to the web for it — search, page reads, its browser, the hand-off to a coding agent; `mine-first` looks in the person's material first; `web-first` leads with the web. Absent or empty: the person's setting, as it stands while the task runs. A caller other than the person's own client can only narrow it to `mine-only`, and a value that is not one of the three reads as `mine-only`. When it is absent the `x-chatpanel-sources` header of the request is read instead. | [optional]
**budget** | Option<[**models::TaskCreateBudget**](TaskCreateBudget.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


