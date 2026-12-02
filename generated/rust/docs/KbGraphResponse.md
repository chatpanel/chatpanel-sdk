# KbGraphResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node** | [**models::KbGraphResponseNode**](KbGraphResponseNode.md) |  | 
**neighbours** | [**Vec<models::KbGraphResponseNeighboursInner>**](KbGraphResponseNeighboursInner.md) |  | 
**to** | Option<**String**> |  | [optional]
**path** | Option<[**Vec<models::KbGraphResponsePathInner>**](KbGraphResponsePathInner.md)> |  | [optional]
**passages** | Option<[**Vec<models::KbGraphResponsePassagesInner>**](KbGraphResponsePassagesInner.md)> | Since 0.149.0 — the passages one step reaches, each with why: `defines it`, `uses it`, `mentions it`, `the section on it`, `in this section`, `refers to it`, `it refers to <Table 3>`, `this passage`. | [optional]
**next** | Option<[**Vec<models::KbGraphResponseNextInner>**](KbGraphResponseNextInner.md)> | Since 0.149.0 — the names to step to next, toward the question when one was sent. | [optional]
**message** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


