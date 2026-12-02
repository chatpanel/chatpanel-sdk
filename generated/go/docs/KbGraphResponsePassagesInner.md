# KbGraphResponsePassagesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | Pointer to **string** |  | [optional] 
**Why** | Pointer to **string** |  | [optional] 
**Title** | Pointer to **string** |  | [optional] 
**Page** | Pointer to **int32** |  | [optional] 
**Label** | Pointer to **string** | The printed page label. | [optional] 
**Section** | Pointer to **string** |  | [optional] 
**Cite** | Pointer to **string** |  | [optional] 
**Text** | Pointer to **string** | The passage&#39;s first characters; read the whole one by id. | [optional] 
**Relevance** | Pointer to **float32** | How much of the question it answers (with &#x60;query&#x60;). | [optional] 

## Methods

### NewKbGraphResponsePassagesInner

`func NewKbGraphResponsePassagesInner() *KbGraphResponsePassagesInner`

NewKbGraphResponsePassagesInner instantiates a new KbGraphResponsePassagesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbGraphResponsePassagesInnerWithDefaults

`func NewKbGraphResponsePassagesInnerWithDefaults() *KbGraphResponsePassagesInner`

NewKbGraphResponsePassagesInnerWithDefaults instantiates a new KbGraphResponsePassagesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbGraphResponsePassagesInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbGraphResponsePassagesInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbGraphResponsePassagesInner) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *KbGraphResponsePassagesInner) HasId() bool`

HasId returns a boolean if a field has been set.

### GetWhy

`func (o *KbGraphResponsePassagesInner) GetWhy() string`

GetWhy returns the Why field if non-nil, zero value otherwise.

### GetWhyOk

`func (o *KbGraphResponsePassagesInner) GetWhyOk() (*string, bool)`

GetWhyOk returns a tuple with the Why field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWhy

`func (o *KbGraphResponsePassagesInner) SetWhy(v string)`

SetWhy sets Why field to given value.

### HasWhy

`func (o *KbGraphResponsePassagesInner) HasWhy() bool`

HasWhy returns a boolean if a field has been set.

### GetTitle

`func (o *KbGraphResponsePassagesInner) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbGraphResponsePassagesInner) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbGraphResponsePassagesInner) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbGraphResponsePassagesInner) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetPage

`func (o *KbGraphResponsePassagesInner) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbGraphResponsePassagesInner) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbGraphResponsePassagesInner) SetPage(v int32)`

SetPage sets Page field to given value.

### HasPage

`func (o *KbGraphResponsePassagesInner) HasPage() bool`

HasPage returns a boolean if a field has been set.

### GetLabel

`func (o *KbGraphResponsePassagesInner) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *KbGraphResponsePassagesInner) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *KbGraphResponsePassagesInner) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *KbGraphResponsePassagesInner) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### GetSection

`func (o *KbGraphResponsePassagesInner) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbGraphResponsePassagesInner) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbGraphResponsePassagesInner) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbGraphResponsePassagesInner) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetCite

`func (o *KbGraphResponsePassagesInner) GetCite() string`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbGraphResponsePassagesInner) GetCiteOk() (*string, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbGraphResponsePassagesInner) SetCite(v string)`

SetCite sets Cite field to given value.

### HasCite

`func (o *KbGraphResponsePassagesInner) HasCite() bool`

HasCite returns a boolean if a field has been set.

### GetText

`func (o *KbGraphResponsePassagesInner) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *KbGraphResponsePassagesInner) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *KbGraphResponsePassagesInner) SetText(v string)`

SetText sets Text field to given value.

### HasText

`func (o *KbGraphResponsePassagesInner) HasText() bool`

HasText returns a boolean if a field has been set.

### GetRelevance

`func (o *KbGraphResponsePassagesInner) GetRelevance() float32`

GetRelevance returns the Relevance field if non-nil, zero value otherwise.

### GetRelevanceOk

`func (o *KbGraphResponsePassagesInner) GetRelevanceOk() (*float32, bool)`

GetRelevanceOk returns a tuple with the Relevance field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRelevance

`func (o *KbGraphResponsePassagesInner) SetRelevance(v float32)`

SetRelevance sets Relevance field to given value.

### HasRelevance

`func (o *KbGraphResponsePassagesInner) HasRelevance() bool`

HasRelevance returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


