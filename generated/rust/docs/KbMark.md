# KbMark

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**docs** | Option<**Vec<String>**> |  | [optional]
**urls** | Option<**Vec<String>**> | Every version of what is published there. | [optional]
**with_tag** | Option<**String**> |  | [optional]
**tags** | Option<**Vec<String>**> |  | [optional]
**add_tags** | Option<**Vec<String>**> |  | [optional]
**remove_tags** | Option<**Vec<String>**> |  | [optional]
**valid_from** | Option<**chrono::NaiveDate**> |  | [optional]
**valid_to** | Option<**chrono::NaiveDate**> |  | [optional]
**basis** | Option<**String**> | What the dates rest on. | [optional]
**proposed** | Option<**bool**> | Published, not adopted: it holds on no day. | [optional]
**excluded** | Option<**bool**> | Kept, and never read. | [optional]
**official** | Option<**String**> | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional]
**why** | Option<**String**> | Why it is excluded. | [optional]
**guides** | Option<[**Vec<models::KbGuideMark>**](KbGuideMark.md)> | Pages that say where the rest is, beyond those found; or one found that is none (`off`). Replaces what was said before. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


