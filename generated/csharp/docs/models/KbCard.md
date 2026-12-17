# ChatPanel.Sdk.Model.KbCard

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Kind** | **string** | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. | 
**Gateway** | **string** | The gateway that holds a remote base. | [optional] 
**Docs** | **int** |  | [optional] 
**Pages** | **int** |  | [optional] 
**Chunks** | **int** |  | [optional] 
**Vectors** | **int** |  | [optional] 
**Entities** | **int** |  | [optional] 
**Notes** | **int** |  | [optional] 
**Coverage** | **int** | Percent of passages meaning search reaches. | [optional] 
**Types** | [**List&lt;KbCardTypesInner&gt;**](KbCardTypesInner.md) |  | [optional] 
**Records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] 
**Strip** | [**List&lt;KbCardStripInner&gt;**](KbCardStripInner.md) |  | [optional] 
**Health** | [**List&lt;KbCardHealthInner&gt;**](KbCardHealthInner.md) |  | [optional] 
**Pill** | [**KbCardPill**](KbCardPill.md) |  | [optional] 
**UpdatedAt** | **long** |  | [optional] 
**SyncedAt** | **long** |  | [optional] 
**Team** | [**KbCardTeam**](KbCardTeam.md) |  | [optional] 
**Reveal** | **bool** | Whether this computer has a file to show. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

