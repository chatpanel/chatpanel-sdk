# KbAddFile

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **string** |  |
**title** | **string** |  | [optional]
**url** | **string** | The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). | [optional]
**pages** | **string** | Read only these pages of it — &#x60;1-386&#x60;, &#x60;2, 10-14&#x60;; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). | [optional]
**work** | **string** | What it is a version of, when its address does not say: editions published at addresses of their own. | [optional]
**valid_from** | **\DateTime** | The day it took effect. Without one, the day it was first added stands in. | [optional]
**valid_to** | **\DateTime** | The first day it no longer holds. | [optional]
**tags** | **string[]** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional]
**proposed** | **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional]
**basis** | **string** | What its dates rest on (gateway 0.207.0+). | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
