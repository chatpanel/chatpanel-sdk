# ChatPanel::KbExtractValue

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **value** | **Object** | Typed as the field is; as written, when rejected. |  |
| **unit** | **String** |  | [optional] |
| **applies_to** | **String** | The case it is limited to, in the document&#39;s words. | [optional] |
| **cases** | **Array&lt;String&gt;** | With &#x60;cases&#x60; asked: which of them it is for, read by code from its words, its table&#39;s caption and heading, or its place. Empty: it names none. | [optional] |
| **cases_by** | **String** | Its words name no case: &#x60;cases&#x60; are those of the place it is printed in. | [optional] |
| **quote** | **String** |  |  |
| **group** | **String** | With an order of authority: the step it came from (gateway 0.207.0+). | [optional] |
| **differs** | **Boolean** | An earlier step states something else for the same case (gateway 0.207.0+). | [optional] |
| **columns** | **String** | When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). | [optional] |
| **cite** | [**KbExtractCite**](KbExtractCite.md) |  | [optional] |
| **doubt** | **String** | Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. | [optional] |
| **via** | [**KbExtractValueVia**](KbExtractValueVia.md) |  | [optional] |
| **confirmed** | **Boolean** | The second look was read and did not refuse it. | [optional] |
| **why** | **String** | On a rejected value: the check it failed. | [optional] |
| **is** | **String** | On one refused by the second look: what the quote is about. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractValue.new(
  value: null,
  unit: null,
  applies_to: null,
  cases: null,
  cases_by: null,
  quote: null,
  group: null,
  differs: null,
  columns: null,
  cite: null,
  doubt: null,
  via: null,
  confirmed: null,
  why: null,
  is: null
)
```

