
# KbExtractValue

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **&#x60;value&#x60;** | [**kotlin.Any**](.md) | Typed as the field is; as written, when rejected. |  |
| **quote** | **kotlin.String** |  |  |
| **unit** | **kotlin.String** |  |  [optional] |
| **appliesTo** | **kotlin.String** | The case it is limited to, in the document&#39;s words. |  [optional] |
| **cases** | **kotlin.collections.List&lt;kotlin.String&gt;** | With &#x60;cases&#x60; asked: which of them it is for, read by code from its words, its table&#39;s caption and heading, or its place. Empty: it names none. |  [optional] |
| **casesBy** | [**inline**](#CasesBy) | Its words name no case: &#x60;cases&#x60; are those of the place it is printed in. |  [optional] |
| **group** | **kotlin.String** | With an order of authority: the step it came from (gateway 0.207.0+). |  [optional] |
| **differs** | **kotlin.Boolean** | An earlier step states something else for the same case (gateway 0.207.0+). |  [optional] |
| **columns** | **kotlin.String** | When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). |  [optional] |
| **cite** | [**KbExtractCite**](KbExtractCite.md) |  |  [optional] |
| **doubt** | **kotlin.String** | Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. |  [optional] |
| **via** | [**KbExtractValueVia**](KbExtractValueVia.md) |  |  [optional] |
| **confirmed** | **kotlin.Boolean** | The second look was read and did not refuse it. |  [optional] |
| **why** | **kotlin.String** | On a rejected value: the check it failed. |  [optional] |
| **&#x60;is&#x60;** | **kotlin.String** | On one refused by the second look: what the quote is about. |  [optional] |


<a id="CasesBy"></a>
## Enum: casesBy
| Name | Value |
| ---- | ----- |
| casesBy | place |



