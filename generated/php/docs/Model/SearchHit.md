# SearchHit

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**score** | **float** |  | [optional]
**title** | **string** |  | [optional]
**type** | [**\ChatPanelSdk\Model\RecordType**](RecordType.md) |  | [optional]
**date** | **int** |  | [optional]
**snippet** | **string** |  | [optional]
**joined** | **bool** | Of &#x60;history.related&#x60;: true for a record about the same thing, false for one that only shares its words. | [optional]
**facet_match** | **string[]** | Which facets this record matched (person, act, said-there, topic, kind) — when facets ranked the results. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
