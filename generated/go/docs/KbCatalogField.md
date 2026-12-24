# KbCatalogField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. | 
**Title** | Pointer to **string** |  | [optional] 
**Meaning** | Pointer to **string** |  | [optional] 
**Group** | Pointer to **string** |  | [optional] 
**Type** | Pointer to **string** |  | [optional] [default to "string"]
**Unit** | Pointer to **string** |  | [optional] 
**Values** | Pointer to [**[]KbCatalogFieldValuesInner**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. | [optional] 
**Means** | Pointer to **map[string]string** | As returned: what each choice stands for. | [optional] 
**Many** | Pointer to **bool** |  | [optional] 
**Min** | Pointer to **float32** |  | [optional] 
**Max** | Pointer to **float32** |  | [optional] 
**Core** | Pointer to **bool** | One of the few to read first. | [optional] 
**Terms** | Pointer to **[]string** | The words documents use for it: searched. | [optional] 
**Avoid** | Pointer to **[]string** | What it is mistaken for: told to the model, never searched. | [optional] 
**Headings** | Pointer to **[]string** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**Guide** | Pointer to **string** |  | [optional] 
**SameAs** | Pointer to **string** | The id of the field it repeats. | [optional] 

## Methods

### NewKbCatalogField

`func NewKbCatalogField(id string, ) *KbCatalogField`

NewKbCatalogField instantiates a new KbCatalogField object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbCatalogFieldWithDefaults

`func NewKbCatalogFieldWithDefaults() *KbCatalogField`

NewKbCatalogFieldWithDefaults instantiates a new KbCatalogField object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbCatalogField) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbCatalogField) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbCatalogField) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbCatalogField) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbCatalogField) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbCatalogField) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbCatalogField) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetMeaning

`func (o *KbCatalogField) GetMeaning() string`

GetMeaning returns the Meaning field if non-nil, zero value otherwise.

### GetMeaningOk

`func (o *KbCatalogField) GetMeaningOk() (*string, bool)`

GetMeaningOk returns a tuple with the Meaning field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMeaning

`func (o *KbCatalogField) SetMeaning(v string)`

SetMeaning sets Meaning field to given value.

### HasMeaning

`func (o *KbCatalogField) HasMeaning() bool`

HasMeaning returns a boolean if a field has been set.

### GetGroup

`func (o *KbCatalogField) GetGroup() string`

GetGroup returns the Group field if non-nil, zero value otherwise.

### GetGroupOk

`func (o *KbCatalogField) GetGroupOk() (*string, bool)`

GetGroupOk returns a tuple with the Group field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroup

`func (o *KbCatalogField) SetGroup(v string)`

SetGroup sets Group field to given value.

### HasGroup

`func (o *KbCatalogField) HasGroup() bool`

HasGroup returns a boolean if a field has been set.

### GetType

`func (o *KbCatalogField) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbCatalogField) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbCatalogField) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbCatalogField) HasType() bool`

HasType returns a boolean if a field has been set.

### GetUnit

`func (o *KbCatalogField) GetUnit() string`

GetUnit returns the Unit field if non-nil, zero value otherwise.

### GetUnitOk

`func (o *KbCatalogField) GetUnitOk() (*string, bool)`

GetUnitOk returns a tuple with the Unit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnit

`func (o *KbCatalogField) SetUnit(v string)`

SetUnit sets Unit field to given value.

### HasUnit

`func (o *KbCatalogField) HasUnit() bool`

HasUnit returns a boolean if a field has been set.

### GetValues

`func (o *KbCatalogField) GetValues() []KbCatalogFieldValuesInner`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *KbCatalogField) GetValuesOk() (*[]KbCatalogFieldValuesInner, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *KbCatalogField) SetValues(v []KbCatalogFieldValuesInner)`

SetValues sets Values field to given value.

### HasValues

`func (o *KbCatalogField) HasValues() bool`

HasValues returns a boolean if a field has been set.

### GetMeans

`func (o *KbCatalogField) GetMeans() map[string]string`

GetMeans returns the Means field if non-nil, zero value otherwise.

### GetMeansOk

`func (o *KbCatalogField) GetMeansOk() (*map[string]string, bool)`

GetMeansOk returns a tuple with the Means field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMeans

`func (o *KbCatalogField) SetMeans(v map[string]string)`

SetMeans sets Means field to given value.

### HasMeans

`func (o *KbCatalogField) HasMeans() bool`

HasMeans returns a boolean if a field has been set.

### GetMany

`func (o *KbCatalogField) GetMany() bool`

GetMany returns the Many field if non-nil, zero value otherwise.

### GetManyOk

`func (o *KbCatalogField) GetManyOk() (*bool, bool)`

GetManyOk returns a tuple with the Many field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMany

`func (o *KbCatalogField) SetMany(v bool)`

SetMany sets Many field to given value.

### HasMany

`func (o *KbCatalogField) HasMany() bool`

HasMany returns a boolean if a field has been set.

### GetMin

`func (o *KbCatalogField) GetMin() float32`

GetMin returns the Min field if non-nil, zero value otherwise.

### GetMinOk

`func (o *KbCatalogField) GetMinOk() (*float32, bool)`

GetMinOk returns a tuple with the Min field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMin

`func (o *KbCatalogField) SetMin(v float32)`

SetMin sets Min field to given value.

### HasMin

`func (o *KbCatalogField) HasMin() bool`

HasMin returns a boolean if a field has been set.

### GetMax

`func (o *KbCatalogField) GetMax() float32`

GetMax returns the Max field if non-nil, zero value otherwise.

### GetMaxOk

`func (o *KbCatalogField) GetMaxOk() (*float32, bool)`

GetMaxOk returns a tuple with the Max field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMax

`func (o *KbCatalogField) SetMax(v float32)`

SetMax sets Max field to given value.

### HasMax

`func (o *KbCatalogField) HasMax() bool`

HasMax returns a boolean if a field has been set.

### GetCore

`func (o *KbCatalogField) GetCore() bool`

GetCore returns the Core field if non-nil, zero value otherwise.

### GetCoreOk

`func (o *KbCatalogField) GetCoreOk() (*bool, bool)`

GetCoreOk returns a tuple with the Core field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCore

`func (o *KbCatalogField) SetCore(v bool)`

SetCore sets Core field to given value.

### HasCore

`func (o *KbCatalogField) HasCore() bool`

HasCore returns a boolean if a field has been set.

### GetTerms

`func (o *KbCatalogField) GetTerms() []string`

GetTerms returns the Terms field if non-nil, zero value otherwise.

### GetTermsOk

`func (o *KbCatalogField) GetTermsOk() (*[]string, bool)`

GetTermsOk returns a tuple with the Terms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTerms

`func (o *KbCatalogField) SetTerms(v []string)`

SetTerms sets Terms field to given value.

### HasTerms

`func (o *KbCatalogField) HasTerms() bool`

HasTerms returns a boolean if a field has been set.

### GetAvoid

`func (o *KbCatalogField) GetAvoid() []string`

GetAvoid returns the Avoid field if non-nil, zero value otherwise.

### GetAvoidOk

`func (o *KbCatalogField) GetAvoidOk() (*[]string, bool)`

GetAvoidOk returns a tuple with the Avoid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvoid

`func (o *KbCatalogField) SetAvoid(v []string)`

SetAvoid sets Avoid field to given value.

### HasAvoid

`func (o *KbCatalogField) HasAvoid() bool`

HasAvoid returns a boolean if a field has been set.

### GetHeadings

`func (o *KbCatalogField) GetHeadings() []string`

GetHeadings returns the Headings field if non-nil, zero value otherwise.

### GetHeadingsOk

`func (o *KbCatalogField) GetHeadingsOk() (*[]string, bool)`

GetHeadingsOk returns a tuple with the Headings field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeadings

`func (o *KbCatalogField) SetHeadings(v []string)`

SetHeadings sets Headings field to given value.

### HasHeadings

`func (o *KbCatalogField) HasHeadings() bool`

HasHeadings returns a boolean if a field has been set.

### GetGuide

`func (o *KbCatalogField) GetGuide() string`

GetGuide returns the Guide field if non-nil, zero value otherwise.

### GetGuideOk

`func (o *KbCatalogField) GetGuideOk() (*string, bool)`

GetGuideOk returns a tuple with the Guide field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuide

`func (o *KbCatalogField) SetGuide(v string)`

SetGuide sets Guide field to given value.

### HasGuide

`func (o *KbCatalogField) HasGuide() bool`

HasGuide returns a boolean if a field has been set.

### GetSameAs

`func (o *KbCatalogField) GetSameAs() string`

GetSameAs returns the SameAs field if non-nil, zero value otherwise.

### GetSameAsOk

`func (o *KbCatalogField) GetSameAsOk() (*string, bool)`

GetSameAsOk returns a tuple with the SameAs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSameAs

`func (o *KbCatalogField) SetSameAs(v string)`

SetSameAs sets SameAs field to given value.

### HasSameAs

`func (o *KbCatalogField) HasSameAs() bool`

HasSameAs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


