# KbGraphRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node** | **string** | A name, a defined term, a section or a topic — or a passage id as a search prints it (&#x60;d3f2a1b4c5d6#12&#x60;). |
**to** | **string** | A second node: the path from &#x60;node&#x60; to it. | [optional]
**query** | **string** | The question the walk is for (since 0.149.0): &#x60;passages&#x60; and &#x60;next&#x60; are ranked toward it. | [optional]
**hops** | **int** |  | [optional] [default to 1]
**kinds** | **string[]** |  | [optional]
**limit** | **int** |  | [optional] [default to 20]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
