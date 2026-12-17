# KbCard

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**kind** | **Kind** | `team`: copied from a bucket by revision; `remote`: held on another gateway. (enum: local, team, remote) | 
**gateway** | Option<**String**> | The gateway that holds a remote base. | [optional]
**docs** | Option<**i32**> |  | [optional]
**pages** | Option<**i32**> |  | [optional]
**chunks** | Option<**i32**> |  | [optional]
**vectors** | Option<**i32**> |  | [optional]
**entities** | Option<**i32**> |  | [optional]
**notes** | Option<**i32**> |  | [optional]
**coverage** | Option<**i32**> | Percent of passages meaning search reaches. | [optional]
**types** | Option<[**Vec<models::KbCardTypesInner>**](KbCardTypesInner.md)> |  | [optional]
**records** | Option<[**models::KbRecordCounts**](KbRecordCounts.md)> |  | [optional]
**strip** | Option<[**Vec<models::KbCardStripInner>**](KbCardStripInner.md)> |  | [optional]
**health** | Option<[**Vec<models::KbCardHealthInner>**](KbCardHealthInner.md)> |  | [optional]
**pill** | Option<[**models::KbCardPill**](KbCardPill.md)> |  | [optional]
**updated_at** | Option<**i64**> |  | [optional]
**synced_at** | Option<**i64**> |  | [optional]
**team** | Option<[**models::KbCardTeam**](KbCardTeam.md)> |  | [optional]
**reveal** | Option<**bool**> | Whether this computer has a file to show. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


