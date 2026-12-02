# KbPageStrip

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Doc** | **string** |  | 
**Title** | Pointer to **string** |  | [optional] 
**Pages** | [**[]KbPageStripPagesInner**](KbPageStripPagesInner.md) |  | 

## Methods

### NewKbPageStrip

`func NewKbPageStrip(doc string, pages []KbPageStripPagesInner, ) *KbPageStrip`

NewKbPageStrip instantiates a new KbPageStrip object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPageStripWithDefaults

`func NewKbPageStripWithDefaults() *KbPageStrip`

NewKbPageStripWithDefaults instantiates a new KbPageStrip object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDoc

`func (o *KbPageStrip) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbPageStrip) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbPageStrip) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetTitle

`func (o *KbPageStrip) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbPageStrip) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbPageStrip) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbPageStrip) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetPages

`func (o *KbPageStrip) GetPages() []KbPageStripPagesInner`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbPageStrip) GetPagesOk() (*[]KbPageStripPagesInner, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbPageStrip) SetPages(v []KbPageStripPagesInner)`

SetPages sets Pages field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


