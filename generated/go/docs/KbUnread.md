# KbUnread

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Doc** | **string** |  | 
**Title** | **string** |  | 
**N** | **int32** | How many pages. | 
**Pages** | **string** | Which, the longest runs first: &#x60;3787-4007, 84&#x60;; ends in &#x60;…&#x60; when cut. | 

## Methods

### NewKbUnread

`func NewKbUnread(doc string, title string, n int32, pages string, ) *KbUnread`

NewKbUnread instantiates a new KbUnread object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbUnreadWithDefaults

`func NewKbUnreadWithDefaults() *KbUnread`

NewKbUnreadWithDefaults instantiates a new KbUnread object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDoc

`func (o *KbUnread) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbUnread) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbUnread) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetTitle

`func (o *KbUnread) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbUnread) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbUnread) SetTitle(v string)`

SetTitle sets Title field to given value.


### GetN

`func (o *KbUnread) GetN() int32`

GetN returns the N field if non-nil, zero value otherwise.

### GetNOk

`func (o *KbUnread) GetNOk() (*int32, bool)`

GetNOk returns a tuple with the N field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetN

`func (o *KbUnread) SetN(v int32)`

SetN sets N field to given value.


### GetPages

`func (o *KbUnread) GetPages() string`

GetPages returns the Pages field if non-nil, zero value otherwise.

### GetPagesOk

`func (o *KbUnread) GetPagesOk() (*string, bool)`

GetPagesOk returns a tuple with the Pages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPages

`func (o *KbUnread) SetPages(v string)`

SetPages sets Pages field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


