# KbTable

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | &#x60;p2862.1&#x60;: its page, and its place there. | [optional] 
**page** | **Int** |  | [optional] 
**caption** | **String** |  | [optional] 
**rows** | **Int** |  | 
**cols** | **Int** |  | 
**head** | **Int** | How many of its first rows are headings. | 
**cells** | [KbTableCell] |  | 
**notes** | [KbTableNote] |  | [optional] 
**how** | **String** | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. | 
**sure** | **Bool** | The reading was checked and held. | 
**why** | **[String]** | What did not hold, when it is not sure. | [optional] 
**box** | **[Double]** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional] 
**of** | **[Double]** | The size of that page. | [optional] 
**part** | **[Int]** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional] 
**first** | **String** | The id of its first part. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


