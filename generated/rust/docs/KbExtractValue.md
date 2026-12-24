# KbExtractValue

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**value** | Option<**serde_json::Value**> | Typed as the field is; as written, when rejected. | 
**unit** | Option<**String**> |  | [optional]
**applies_to** | Option<**String**> | The case it is limited to, in the document's words. | [optional]
**cases** | Option<**Vec<String>**> | With `cases` asked: which of them it is for, read by code from its words, its table's caption and heading, or its place. Empty: it names none. | [optional]
**cases_by** | Option<**CasesBy**> | How `cases` is known where its words name none: `place`, the part of the document it is printed in; `column`, the column or table of the case it was read from (gateway 0.260.0+). (enum: place, column) | [optional]
**times** | Option<**f64**> | The line's own label counts in multiples (\"Thousands of Sq. Ft.\"): `value` is the figure as printed, times this. | [optional]
**printed** | Option<**String**> | The amount as printed, where the words give it in another unit of the field's kind (\"42 inches\" for 3.5 feet): `value` is in the field's own. | [optional]
**when** | Option<**String**> | The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words. | [optional]
**quote** | **String** |  | 
**group** | Option<**String**> | With an order of authority: the step it came from (gateway 0.207.0+). | [optional]
**differs** | Option<**bool**> | An earlier step states something else for the same case (gateway 0.207.0+). | [optional]
**columns** | Option<**String**> | When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). | [optional]
**cite** | Option<[**models::KbExtractCite**](KbExtractCite.md)> |  | [optional]
**doubt** | Option<**String**> | Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. | [optional]
**via** | Option<[**models::KbExtractValueVia**](KbExtractValueVia.md)> |  | [optional]
**confirmed** | Option<**bool**> | The second look was read and did not refuse it. | [optional]
**why** | Option<**String**> | On a rejected value: the check it failed. | [optional]
**is** | Option<**String**> | On one refused by the second look: what the quote is about. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


