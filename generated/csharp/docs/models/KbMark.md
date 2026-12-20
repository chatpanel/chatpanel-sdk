# ChatPanel.Sdk.Model.KbMark
The documents it is for - `docs`, `urls`, `withTag` - and what is known of them. `null` clears a key.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Docs** | **List&lt;string&gt;** |  | [optional] 
**Urls** | **List&lt;string&gt;** | Every version of what is published there. | [optional] 
**WithTag** | **string** |  | [optional] 
**Tags** | **List&lt;string&gt;** |  | [optional] 
**AddTags** | **List&lt;string&gt;** |  | [optional] 
**RemoveTags** | **List&lt;string&gt;** |  | [optional] 
**ValidFrom** | **DateOnly** |  | [optional] 
**ValidTo** | **DateOnly** |  | [optional] 
**Basis** | **string** | What the dates rest on. | [optional] 
**Proposed** | **bool** | Published, not adopted: it holds on no day. | [optional] 
**Excluded** | **bool** | Kept, and never read. | [optional] 
**Official** | **string** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional] 
**Why** | **string** | Why it is excluded. | [optional] 
**Guides** | [**List&lt;KbGuideMark&gt;**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

