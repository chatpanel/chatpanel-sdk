# TaskNeed

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Answer with this as needId. | 
**kind** | **Kind** |  (enum: takeover, approve, question) | 
**prompt** | **String** |  | 
**url** | Option<**String**> |  | [optional]
**commit** | Option<**Commit**> | An approval's kind of commit (null on other asks, and on approvals from before 0.189.0). (enum: submit, send-details, agree, pay, book, delete, signin, account, publish, ) | [optional]
**expires_at** | **i64** |  | 
**choices** | Option<[**Vec<models::TaskChoice>**](TaskChoice.md)> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


