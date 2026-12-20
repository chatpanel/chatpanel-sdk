# KbExtractRequestCasesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Names** | Pointer to **[]string** | Other ways the documents write it, besides the id. | [optional] 
**Places** | Pointer to **[]string** | The parts of the documents that set it out: a chapter&#39;s or a section&#39;s number (&#x60;23.45&#x60;), or the words of a heading. It is looked for there, with the other cases of the same place, and a figure for it printed elsewhere does not end the search. | [optional] 

## Methods

### NewKbExtractRequestCasesInner

`func NewKbExtractRequestCasesInner(id string, ) *KbExtractRequestCasesInner`

NewKbExtractRequestCasesInner instantiates a new KbExtractRequestCasesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractRequestCasesInnerWithDefaults

`func NewKbExtractRequestCasesInnerWithDefaults() *KbExtractRequestCasesInner`

NewKbExtractRequestCasesInnerWithDefaults instantiates a new KbExtractRequestCasesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbExtractRequestCasesInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbExtractRequestCasesInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbExtractRequestCasesInner) SetId(v string)`

SetId sets Id field to given value.


### GetNames

`func (o *KbExtractRequestCasesInner) GetNames() []string`

GetNames returns the Names field if non-nil, zero value otherwise.

### GetNamesOk

`func (o *KbExtractRequestCasesInner) GetNamesOk() (*[]string, bool)`

GetNamesOk returns a tuple with the Names field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNames

`func (o *KbExtractRequestCasesInner) SetNames(v []string)`

SetNames sets Names field to given value.

### HasNames

`func (o *KbExtractRequestCasesInner) HasNames() bool`

HasNames returns a boolean if a field has been set.

### GetPlaces

`func (o *KbExtractRequestCasesInner) GetPlaces() []string`

GetPlaces returns the Places field if non-nil, zero value otherwise.

### GetPlacesOk

`func (o *KbExtractRequestCasesInner) GetPlacesOk() (*[]string, bool)`

GetPlacesOk returns a tuple with the Places field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPlaces

`func (o *KbExtractRequestCasesInner) SetPlaces(v []string)`

SetPlaces sets Places field to given value.

### HasPlaces

`func (o *KbExtractRequestCasesInner) HasPlaces() bool`

HasPlaces returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


