# KbKnownValue

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Value** | **interface{}** | As the documents state it. | 
**AppliesTo** | Pointer to **string** |  | [optional] 
**Url** | Pointer to **string** | The address of the document that states it — outlives the index, as a passage id does not. | [optional] 
**Doc** | Pointer to **string** |  | [optional] 
**Page** | Pointer to **int32** |  | [optional] 

## Methods

### NewKbKnownValue

`func NewKbKnownValue(value interface{}, ) *KbKnownValue`

NewKbKnownValue instantiates a new KbKnownValue object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbKnownValueWithDefaults

`func NewKbKnownValueWithDefaults() *KbKnownValue`

NewKbKnownValueWithDefaults instantiates a new KbKnownValue object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetValue

`func (o *KbKnownValue) GetValue() interface{}`

GetValue returns the Value field if non-nil, zero value otherwise.

### GetValueOk

`func (o *KbKnownValue) GetValueOk() (*interface{}, bool)`

GetValueOk returns a tuple with the Value field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValue

`func (o *KbKnownValue) SetValue(v interface{})`

SetValue sets Value field to given value.


### SetValueNil

`func (o *KbKnownValue) SetValueNil(b bool)`

 SetValueNil sets the value for Value to be an explicit nil

### UnsetValue
`func (o *KbKnownValue) UnsetValue()`

UnsetValue ensures that no value is present for Value, not even an explicit nil
### GetAppliesTo

`func (o *KbKnownValue) GetAppliesTo() string`

GetAppliesTo returns the AppliesTo field if non-nil, zero value otherwise.

### GetAppliesToOk

`func (o *KbKnownValue) GetAppliesToOk() (*string, bool)`

GetAppliesToOk returns a tuple with the AppliesTo field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAppliesTo

`func (o *KbKnownValue) SetAppliesTo(v string)`

SetAppliesTo sets AppliesTo field to given value.

### HasAppliesTo

`func (o *KbKnownValue) HasAppliesTo() bool`

HasAppliesTo returns a boolean if a field has been set.

### GetUrl

`func (o *KbKnownValue) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *KbKnownValue) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *KbKnownValue) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *KbKnownValue) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetDoc

`func (o *KbKnownValue) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbKnownValue) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbKnownValue) SetDoc(v string)`

SetDoc sets Doc field to given value.

### HasDoc

`func (o *KbKnownValue) HasDoc() bool`

HasDoc returns a boolean if a field has been set.

### GetPage

`func (o *KbKnownValue) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbKnownValue) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbKnownValue) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbKnownValue) HasPage() bool`

HasPage returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


