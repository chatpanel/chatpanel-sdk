# WebSearchResponsePage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Engine** | **string** | The engine whose results page it was. | 
**Text** | Pointer to **string** |  | [optional] 
**Related** | Pointer to **[]string** |  | [optional] 

## Methods

### NewWebSearchResponsePage

`func NewWebSearchResponsePage(engine string, ) *WebSearchResponsePage`

NewWebSearchResponsePage instantiates a new WebSearchResponsePage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewWebSearchResponsePageWithDefaults

`func NewWebSearchResponsePageWithDefaults() *WebSearchResponsePage`

NewWebSearchResponsePageWithDefaults instantiates a new WebSearchResponsePage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetEngine

`func (o *WebSearchResponsePage) GetEngine() string`

GetEngine returns the Engine field if non-nil, zero value otherwise.

### GetEngineOk

`func (o *WebSearchResponsePage) GetEngineOk() (*string, bool)`

GetEngineOk returns a tuple with the Engine field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEngine

`func (o *WebSearchResponsePage) SetEngine(v string)`

SetEngine sets Engine field to given value.


### GetText

`func (o *WebSearchResponsePage) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *WebSearchResponsePage) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *WebSearchResponsePage) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *WebSearchResponsePage) HasText() bool`

HasText returns a boolean if a field has been set.

### GetRelated

`func (o *WebSearchResponsePage) GetRelated() []string`

GetRelated returns the Related field if non-nil, zero value otherwise.

### GetRelatedOk

`func (o *WebSearchResponsePage) GetRelatedOk() (*[]string, bool)`

GetRelatedOk returns a tuple with the Related field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRelated

`func (o *WebSearchResponsePage) SetRelated(v []string)`

SetRelated sets Related field to given value.

### HasRelated

`func (o *WebSearchResponsePage) HasRelated() bool`

HasRelated returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


