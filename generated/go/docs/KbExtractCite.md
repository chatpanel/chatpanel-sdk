# KbExtractCite

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Passage** | **string** |  | 
**Kb** | Pointer to **string** |  | [optional] 
**Doc** | **string** |  | 
**Title** | Pointer to **string** |  | [optional] 
**Page** | **int32** |  | 
**Label** | Pointer to **string** | The number printed on the page. | [optional] 
**Section** | Pointer to **string** |  | [optional] 
**Cite** | Pointer to **string** |  | [optional] 
**Url** | Pointer to **string** |  | [optional] 
**K** | Pointer to **string** |  | [optional] 
**Past** | Pointer to **bool** | From a version that does not hold on the day asked about. | [optional] 
**Form** | Pointer to **string** | &#x60;picture&#x60;: read from a picture by a model. | [optional] 
**Table** | Pointer to [**KbCellCite**](KbCellCite.md) |  | [optional] 
**Cover** | Pointer to **float32** | On a field&#39;s &#x60;passages&#x60;: the share of the field&#39;s own words it carries. | [optional] 

## Methods

### NewKbExtractCite

`func NewKbExtractCite(passage string, doc string, page int32, ) *KbExtractCite`

NewKbExtractCite instantiates a new KbExtractCite object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractCiteWithDefaults

`func NewKbExtractCiteWithDefaults() *KbExtractCite`

NewKbExtractCiteWithDefaults instantiates a new KbExtractCite object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPassage

`func (o *KbExtractCite) GetPassage() string`

GetPassage returns the Passage field if non-nil, zero value otherwise.

### GetPassageOk

`func (o *KbExtractCite) GetPassageOk() (*string, bool)`

GetPassageOk returns a tuple with the Passage field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassage

`func (o *KbExtractCite) SetPassage(v string)`

SetPassage sets Passage field to given value.


### GetKb

`func (o *KbExtractCite) GetKb() string`

GetKb returns the Kb field if non-nil, zero value otherwise.

### GetKbOk

`func (o *KbExtractCite) GetKbOk() (*string, bool)`

GetKbOk returns a tuple with the Kb field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKb

`func (o *KbExtractCite) SetKb(v string)`

SetKb sets Kb field to given value.

### HasKb

`func (o *KbExtractCite) HasKb() bool`

HasKb returns a boolean if a field has been set.

### GetDoc

`func (o *KbExtractCite) GetDoc() string`

GetDoc returns the Doc field if non-nil, zero value otherwise.

### GetDocOk

`func (o *KbExtractCite) GetDocOk() (*string, bool)`

GetDocOk returns a tuple with the Doc field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDoc

`func (o *KbExtractCite) SetDoc(v string)`

SetDoc sets Doc field to given value.


### GetTitle

`func (o *KbExtractCite) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbExtractCite) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbExtractCite) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbExtractCite) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetPage

`func (o *KbExtractCite) GetPage() int32`

GetPage returns the Page field if non-nil, zero value otherwise.

### GetPageOk

`func (o *KbExtractCite) GetPageOk() (*int32, bool)`

GetPageOk returns a tuple with the Page field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPage

`func (o *KbExtractCite) SetPage(v int32)`

SetPage sets Page field to given value.


### GetLabel

`func (o *KbExtractCite) GetLabel() string`

GetLabel returns the Label field if non-nil, zero value otherwise.

### GetLabelOk

`func (o *KbExtractCite) GetLabelOk() (*string, bool)`

GetLabelOk returns a tuple with the Label field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLabel

`func (o *KbExtractCite) SetLabel(v string)`

SetLabel sets Label field to given value.

### HasLabel

`func (o *KbExtractCite) HasLabel() bool`

HasLabel returns a boolean if a field has been set.

### GetSection

`func (o *KbExtractCite) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbExtractCite) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbExtractCite) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbExtractCite) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetCite

`func (o *KbExtractCite) GetCite() string`

GetCite returns the Cite field if non-nil, zero value otherwise.

### GetCiteOk

`func (o *KbExtractCite) GetCiteOk() (*string, bool)`

GetCiteOk returns a tuple with the Cite field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCite

`func (o *KbExtractCite) SetCite(v string)`

SetCite sets Cite field to given value.

### HasCite

`func (o *KbExtractCite) HasCite() bool`

HasCite returns a boolean if a field has been set.

### GetUrl

`func (o *KbExtractCite) GetUrl() string`

GetUrl returns the Url field if non-nil, zero value otherwise.

### GetUrlOk

`func (o *KbExtractCite) GetUrlOk() (*string, bool)`

GetUrlOk returns a tuple with the Url field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUrl

`func (o *KbExtractCite) SetUrl(v string)`

SetUrl sets Url field to given value.

### HasUrl

`func (o *KbExtractCite) HasUrl() bool`

HasUrl returns a boolean if a field has been set.

### GetK

`func (o *KbExtractCite) GetK() string`

GetK returns the K field if non-nil, zero value otherwise.

### GetKOk

`func (o *KbExtractCite) GetKOk() (*string, bool)`

GetKOk returns a tuple with the K field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetK

`func (o *KbExtractCite) SetK(v string)`

SetK sets K field to given value.

### HasK

`func (o *KbExtractCite) HasK() bool`

HasK returns a boolean if a field has been set.

### GetPast

`func (o *KbExtractCite) GetPast() bool`

GetPast returns the Past field if non-nil, zero value otherwise.

### GetPastOk

`func (o *KbExtractCite) GetPastOk() (*bool, bool)`

GetPastOk returns a tuple with the Past field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPast

`func (o *KbExtractCite) SetPast(v bool)`

SetPast sets Past field to given value.

### HasPast

`func (o *KbExtractCite) HasPast() bool`

HasPast returns a boolean if a field has been set.

### GetForm

`func (o *KbExtractCite) GetForm() string`

GetForm returns the Form field if non-nil, zero value otherwise.

### GetFormOk

`func (o *KbExtractCite) GetFormOk() (*string, bool)`

GetFormOk returns a tuple with the Form field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetForm

`func (o *KbExtractCite) SetForm(v string)`

SetForm sets Form field to given value.

### HasForm

`func (o *KbExtractCite) HasForm() bool`

HasForm returns a boolean if a field has been set.

### GetTable

`func (o *KbExtractCite) GetTable() KbCellCite`

GetTable returns the Table field if non-nil, zero value otherwise.

### GetTableOk

`func (o *KbExtractCite) GetTableOk() (*KbCellCite, bool)`

GetTableOk returns a tuple with the Table field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTable

`func (o *KbExtractCite) SetTable(v KbCellCite)`

SetTable sets Table field to given value.

### HasTable

`func (o *KbExtractCite) HasTable() bool`

HasTable returns a boolean if a field has been set.

### GetCover

`func (o *KbExtractCite) GetCover() float32`

GetCover returns the Cover field if non-nil, zero value otherwise.

### GetCoverOk

`func (o *KbExtractCite) GetCoverOk() (*float32, bool)`

GetCoverOk returns a tuple with the Cover field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCover

`func (o *KbExtractCite) SetCover(v float32)`

SetCover sets Cover field to given value.

### HasCover

`func (o *KbExtractCite) HasCover() bool`

HasCover returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


