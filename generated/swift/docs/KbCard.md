# KbCard

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**kind** | **String** | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. | 
**gateway** | **String** | The gateway that holds a remote base. | [optional] 
**docs** | **Int** |  | [optional] 
**pages** | **Int** |  | [optional] 
**chunks** | **Int** |  | [optional] 
**vectors** | **Int** |  | [optional] 
**entities** | **Int** |  | [optional] 
**notes** | **Int** |  | [optional] 
**coverage** | **Int** | Percent of passages meaning search reaches. | [optional] 
**types** | [KbCardTypesInner] |  | [optional] 
**records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] 
**strip** | [KbCardStripInner] |  | [optional] 
**health** | [KbCardHealthInner] |  | [optional] 
**pill** | [**KbCardPill**](KbCardPill.md) |  | [optional] 
**updatedAt** | **Int64** |  | [optional] 
**syncedAt** | **Int64** |  | [optional] 
**team** | [**KbCardTeam**](KbCardTeam.md) |  | [optional] 
**reveal** | **Bool** | Whether this computer has a file to show. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


