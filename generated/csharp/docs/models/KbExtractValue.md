# ChatPanel.Sdk.Model.KbExtractValue

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Quote** | **string** |  | 
**Value** | **Object** | Typed as the field is; as written, when rejected. | 
**Unit** | **string** |  | [optional] 
**AppliesTo** | **string** | The case it is limited to, in the document&#39;s words. | [optional] 
**Cases** | **List&lt;string&gt;** | With &#x60;cases&#x60; asked: which of them it is for, read by code from its words, its table&#39;s caption and heading, or its place. Empty: it names none. | [optional] 
**CasesBy** | **string** | How &#x60;cases&#x60; is known where its words name none: &#x60;place&#x60;, the part of the document it is printed in; &#x60;column&#x60;, the column or table of the case it was read from (gateway 0.260.0+). | [optional] 
**Times** | **decimal** | The line&#39;s own label counts in multiples (\&quot;Thousands of Sq. Ft.\&quot;): &#x60;value&#x60; is the figure as printed, times this. | [optional] 
**Group** | **string** | With an order of authority: the step it came from (gateway 0.207.0+). | [optional] 
**Differs** | **bool** | An earlier step states something else for the same case (gateway 0.207.0+). | [optional] 
**Columns** | **string** | When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). | [optional] 
**Cite** | [**KbExtractCite**](KbExtractCite.md) |  | [optional] 
**Doubt** | **string** | Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. | [optional] 
**Via** | [**KbExtractValueVia**](KbExtractValueVia.md) |  | [optional] 
**Confirmed** | **bool** | The second look was read and did not refuse it. | [optional] 
**Why** | **string** | On a rejected value: the check it failed. | [optional] 
**Is** | **string** | On one refused by the second look: what the quote is about. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

