# KbResearchResponseFamilyGroupsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The table's passage id. | 
**name** | **String** | What names its schedule: its lead-in lines (and, for columns, its own first heading). | 
**page** | **i32** |  | 
**section** | Option<**String**> |  | [optional]
**cite** | **String** |  | 
**head** | Option<**String**> | The table's header row. | [optional]
**rows** | **Vec<String>** | Its rows, cells joined by ` | `, in the document's words. | 
**also** | [**Vec<models::KbResearchResponseFamilyGroupsInnerAlsoInner>**](KbResearchResponseFamilyGroupsInnerAlsoInner.md) | The other schedules whose rows are the same. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


