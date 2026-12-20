# KbMark

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**docs** | **string[]** |  | [optional]
**urls** | **string[]** | Every version of what is published there. | [optional]
**with_tag** | **string** |  | [optional]
**tags** | **string[]** |  | [optional]
**add_tags** | **string[]** |  | [optional]
**remove_tags** | **string[]** |  | [optional]
**valid_from** | **\DateTime** |  | [optional]
**valid_to** | **\DateTime** |  | [optional]
**basis** | **string** | What the dates rest on. | [optional]
**proposed** | **bool** | Published, not adopted: it holds on no day. | [optional]
**excluded** | **bool** | Kept, and never read. | [optional]
**official** | **string** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional]
**why** | **string** | Why it is excluded. | [optional]
**guides** | [**\ChatPanelSdk\Model\KbGuideMark[]**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
