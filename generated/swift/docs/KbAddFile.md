# KbAddFile

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **String** |  | 
**title** | **String** |  | [optional] 
**url** | **String** | The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). | [optional] 
**pages** | **String** | Read only these pages of it — &#x60;1-386&#x60;, &#x60;2, 10-14&#x60;; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). | [optional] 
**work** | **String** | What it is a version of, when its address does not say: editions published at addresses of their own. | [optional] 
**validFrom** | **Date** | The day it took effect. Without one, the day it was first added stands in. | [optional] 
**validTo** | **Date** | The first day it no longer holds. | [optional] 
**tags** | **[String]** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] 
**proposed** | **Bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**basis** | **String** | What its dates rest on (gateway 0.207.0+). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


