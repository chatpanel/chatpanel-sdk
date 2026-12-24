# KbExtractValue

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Value** | **interface{}** | Typed as the field is; as written, when rejected. | 
**Unit** | Pointer to **string** |  | [optional] 
**AppliesTo** | Pointer to **string** | The case it is limited to, in the document&#39;s words. | [optional] 
**Cases** | Pointer to **[]string** | With &#x60;cases&#x60; asked: which of them it is for, read by code from its words, its table&#39;s caption and heading, or its place. Empty: it names none. | [optional] 
**CasesBy** | Pointer to **string** | How &#x60;cases&#x60; is known where its words name none: &#x60;place&#x60;, the part of the document it is printed in; &#x60;column&#x60;, the column or table of the case it was read from (gateway 0.260.0+). | [optional] 
**Times** | Pointer to **float32** | The line&#39;s own label counts in multiples (\&quot;Thousands of Sq. Ft.\&quot;): &#x60;value&#x60; is the figure as printed, times this. | [optional] 
**Printed** | Pointer to **string** | The amount as printed, where the words give it in another unit of the field&#39;s kind (\&quot;42 inches\&quot; for 3.5 feet): &#x60;value&#x60; is in the field&#39;s own. | [optional] 
**When** | Pointer to **string** | The part of the documents it stands in holds for the case only on this condition (an overlay, a program): what must be true, in a few words. | [optional] 
**Quote** | **string** |  | 
**Group** | Pointer to **string** | With an order of authority: the step it came from (gateway 0.207.0+). | [optional] 
**Differs** | Pointer to **bool** | An earlier step states something else for the same case (gateway 0.207.0+). | [optional] 
**Columns** | Pointer to **string** | When the quote is a row of a table: the headings of its columns (gateway 0.203.2+). | [optional] 
**Cite** | Pointer to [**KbExtractCite**](KbExtractCite.md) |  | [optional] 
**Doubt** | Pointer to **string** | Why a person should look at it: the table it was read from did not check out, or it was given without the condition it stands under. | [optional] 
**Via** | Pointer to [**KbExtractValueVia**](KbExtractValueVia.md) |  | [optional] 
**Confirmed** | Pointer to **bool** | The second look was read and did not refuse it. | [optional] 
**Why** | Pointer to **string** | On a rejected value: the check it failed. | [optional] 
**Is** | Pointer to **string** | On one refused by the second look: what the quote is about. | [optional] 

## Methods

### NewKbExtractValue

`func NewKbExtractValue(value interface{}, quote string, ) *KbExtractValue`

NewKbExtractValue instantiates a new KbExtractValue object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractValueWithDefaults

`func NewKbExtractValueWithDefaults() *KbExtractValue`

NewKbExtractValueWithDefaults instantiates a new KbExtractValue object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetValue

`func (o *KbExtractValue) GetValue() interface{}`

GetValue returns the Value field if non-nil, zero value otherwise.

### GetValueOk

`func (o *KbExtractValue) GetValueOk() (*interface{}, bool)`

GetValueOk returns a tuple with the Value field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValue

`func (o *KbExtractValue) SetValue(v interface{})`

SetValue sets Value field to given value.


### SetValueNil

`func (o *KbExtractValue) SetValueNil(b bool)`

 SetValueNil sets the value for Value to be an explicit nil

### UnsetValue
`func (o *KbExtractValue) UnsetValue()`

UnsetValue ensures that no value is present for Value, not even an explicit nil
### GetUnit

`func (o *KbExtractValue) GetUnit() string`

GetUnit returns the Unit field if non-nil, zero value otherwise.

### GetUnitOk

`func (o *KbExtractValue) GetUnitOk() (*string, bool)`

GetUnitOk returns a tuple with the Unit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnit

`func (o *KbExtractValue) SetUnit(v string)`

SetUnit sets Unit field to given value.

### HasUnit

`func (o *KbExtractValue) HasUnit() bool`

HasUnit returns a boolean if a field has been set.

### GetAppliesTo

`func (o *KbExtractValue) GetAppliesTo() string`

GetAppliesTo returns the AppliesTo field if non-nil, zero value otherwise.

### GetAppliesToOk

`func (o *KbExtractValue) GetAppliesToOk() (*string, bool)`

GetAppliesToOk returns a tuple with the AppliesTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAppliesTo

`func (o *KbExtractValue) SetAppliesTo(v string)`

SetAppliesTo sets AppliesTo field to given value.

### HasAppliesTo

`func (o *KbExtractValue) HasAppliesTo() bool`

HasAppliesTo returns a boolean if a field has been set.

### GetCases

`func (o *KbExtractValue) GetCases() []string`

GetCases returns the Cases field if non-nil, zero value otherwise.

### GetCasesOk

`func (o *KbExtractValue) GetCasesOk() (*[]string, bool)`

GetCasesOk returns a tuple with the Cases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCases

`func (o *KbExtractValue) SetCases(v []string)`

SetCases sets Cases field to given value.

### HasCases

`func (o *KbExtractValue) HasCases() bool`

HasCases returns a boolean if a field has been set.

### GetCasesBy

`func (o *KbExtractValue) GetCasesBy() string`

GetCasesBy returns the CasesBy field if non-nil, zero value otherwise.

### GetCasesByOk

`func (o *KbExtractValue) GetCasesByOk() (*string, bool)`

GetCasesByOk returns a tuple with the CasesBy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCasesBy

`func (o *KbExtractValue) SetCasesBy(v string)`

SetCasesBy sets CasesBy field to given value.

### HasCasesBy

`func (o *KbExtractValue) HasCasesBy() bool`

HasCasesBy returns a boolean if a field has been set.

### GetTimes

`func (o *KbExtractValue) GetTimes() float32`

GetTimes returns the Times field if non-nil, zero value otherwise.

### GetTimesOk

`func (o *KbExtractValue) GetTimesOk() (*float32, bool)`

GetTimesOk returns a tuple with the Times field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTimes

`func (o *KbExtractValue) SetTimes(v float32)`

SetTimes sets Times field to given value.

### HasTimes

`func (o *KbExtractValue) HasTimes() bool`

HasTimes returns a boolean if a field has been set.

### GetPrinted

`func (o *KbExtractValue) GetPrinted() string`

GetPrinted returns the Printed field if non-nil, zero value otherwise.

### GetPrintedOk

`func (o *KbExtractValue) GetPrintedOk() (*string, bool)`

GetPrintedOk returns a tuple with the Printed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrinted

`func (o *KbExtractValue) SetPrinted(v string)`

SetPrinted sets Printed field to given value.

### HasPrinted

`func (o *KbExtractValue) HasPrinted() bool`

HasPrinted returns a boolean if a field has been set.

### GetWhen

`func (o *KbExtractValue) GetWhen() string`

GetWhen returns the When field if non-nil, zero value otherwise.

### GetWhenOk

`func (o *KbExtractValue) GetWhenOk() (*string, bool)`

GetWhenOk returns a tuple with the When field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhen

`func (o *KbExtractValue) SetWhen(v string)`

SetWhen sets When field to given value.

### HasWhen

`func (o *KbExtractValue) HasWhen() bool`

HasWhen returns a boolean if a field has been set.

### GetQuote

`func (o *KbExtractValue) GetQuote() string`

GetQuote returns the Quote field if non-nil, zero value otherwise.

### GetQuoteOk

`func (o *KbExtractValue) GetQuoteOk() (*string, bool)`

GetQuoteOk returns a tuple with the Quote field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetQuote

`func (o *KbExtractValue) SetQuote(v string)`

SetQuote sets Quote field to given value.


### GetGroup

`func (o *KbExtractValue) GetGroup() string`

GetGroup returns the Group field if non-nil, zero value otherwise.

### GetGroupOk

`func (o *KbExtractValue) GetGroupOk() (*string, bool)`

GetGroupOk returns a tuple with the Group field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroup

`func (o *KbExtractValue) SetGroup(v string)`

SetGroup sets Group field to given value.

### HasGroup

`func (o *KbExtractValue) HasGroup() bool`

HasGroup returns a boolean if a field has been set.

### GetDiffers

`func (o *KbExtractValue) GetDiffers() bool`

GetDiffers returns the Differs field if non-nil, zero value otherwise.

### GetDiffersOk

`func (o *KbExtractValue) GetDiffersOk() (*bool, bool)`

GetDiffersOk returns a tuple with the Differs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDiffers

`func (o *KbExtractValue) SetDiffers(v bool)`

SetDiffers sets Differs field to given value.

### HasDiffers

`func (o *KbExtractValue) HasDiffers() bool`

HasDiffers returns a boolean if a field has been set.

### GetColumns

`func (o *KbExtractValue) GetColumns() string`

GetColumns returns the Columns field if non-nil, zero value otherwise.

### GetColumnsOk

`func (o *KbExtractValue) GetColumnsOk() (*string, bool)`

GetColumnsOk returns a tuple with the Columns field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetColumns

`func (o *KbExtractValue) SetColumns(v string)`

SetColumns sets Columns field to given value.

### HasColumns

`func (o *KbExtractValue) HasColumns() bool`

HasColumns returns a boolean if a field has been set.

### GetCite

`func (o *KbExtractValue) GetCite() KbExtractCite`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbExtractValue) GetCiteOk() (*KbExtractCite, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbExtractValue) SetCite(v KbExtractCite)`

SetCite sets Cite field to given value.

### HasCite

`func (o *KbExtractValue) HasCite() bool`

HasCite returns a boolean if a field has been set.

### GetDoubt

`func (o *KbExtractValue) GetDoubt() string`

GetDoubt returns the Doubt field if non-nil, zero value otherwise.

### GetDoubtOk

`func (o *KbExtractValue) GetDoubtOk() (*string, bool)`

GetDoubtOk returns a tuple with the Doubt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoubt

`func (o *KbExtractValue) SetDoubt(v string)`

SetDoubt sets Doubt field to given value.

### HasDoubt

`func (o *KbExtractValue) HasDoubt() bool`

HasDoubt returns a boolean if a field has been set.

### GetVia

`func (o *KbExtractValue) GetVia() KbExtractValueVia`

GetVia returns the Via field if non-nil, zero value otherwise.

### GetViaOk

`func (o *KbExtractValue) GetViaOk() (*KbExtractValueVia, bool)`

GetViaOk returns a tuple with the Via field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVia

`func (o *KbExtractValue) SetVia(v KbExtractValueVia)`

SetVia sets Via field to given value.

### HasVia

`func (o *KbExtractValue) HasVia() bool`

HasVia returns a boolean if a field has been set.

### GetConfirmed

`func (o *KbExtractValue) GetConfirmed() bool`

GetConfirmed returns the Confirmed field if non-nil, zero value otherwise.

### GetConfirmedOk

`func (o *KbExtractValue) GetConfirmedOk() (*bool, bool)`

GetConfirmedOk returns a tuple with the Confirmed field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConfirmed

`func (o *KbExtractValue) SetConfirmed(v bool)`

SetConfirmed sets Confirmed field to given value.

### HasConfirmed

`func (o *KbExtractValue) HasConfirmed() bool`

HasConfirmed returns a boolean if a field has been set.

### GetWhy

`func (o *KbExtractValue) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbExtractValue) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbExtractValue) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbExtractValue) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### GetIs

`func (o *KbExtractValue) GetIs() string`

GetIs returns the Is field if non-nil, zero value otherwise.

### GetIsOk

`func (o *KbExtractValue) GetIsOk() (*string, bool)`

GetIsOk returns a tuple with the Is field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIs

`func (o *KbExtractValue) SetIs(v string)`

SetIs sets Is field to given value.

### HasIs

`func (o *KbExtractValue) HasIs() bool`

HasIs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


