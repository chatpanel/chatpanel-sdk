# KbExtractField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | Pointer to **string** | What the field is called; the id&#39;s words when absent. | [optional] 
**Description** | Pointer to **string** | What it means — searched, and told to the model. | [optional] 
**Section** | Pointer to **string** |  | [optional] 
**Type** | Pointer to **string** |  | [optional] [default to "string"]
**Values** | Pointer to **[]string** | The choices of an &#x60;enum&#x60;. | [optional] 
**Many** | Pointer to **bool** | The field may hold several values; otherwise two for one case are a conflict. | [optional] [default to false]
**Min** | Pointer to **float32** |  | [optional] 
**Max** | Pointer to **float32** |  | [optional] 
**Unit** | Pointer to **string** |  | [optional] 
**Terms** | Pointer to **[]string** | Other words documents use for it: the first 15 are searched. | [optional] 
**Avoid** | Pointer to **[]string** | What it is mistaken for: told to the model, never searched. | [optional] 
**Headings** | Pointer to **[]string** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**Guide** | Pointer to **string** | How to read it, in plain words: told to the model. | [optional] 
**SameAs** | Pointer to **string** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional] 

## Methods

### NewKbExtractField

`func NewKbExtractField(id string, ) *KbExtractField`

NewKbExtractField instantiates a new KbExtractField object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractFieldWithDefaults

`func NewKbExtractFieldWithDefaults() *KbExtractField`

NewKbExtractFieldWithDefaults instantiates a new KbExtractField object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *KbExtractField) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbExtractField) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbExtractField) SetId(v string)`

SetId sets Id field to given value.


### GetTitle

`func (o *KbExtractField) GetTitle() string`

GetTitle returns the Title field if non-nil, zero value otherwise.

### GetTitleOk

`func (o *KbExtractField) GetTitleOk() (*string, bool)`

GetTitleOk returns a tuple with the Title field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTitle

`func (o *KbExtractField) SetTitle(v string)`

SetTitle sets Title field to given value.

### HasTitle

`func (o *KbExtractField) HasTitle() bool`

HasTitle returns a boolean if a field has been set.

### GetDescription

`func (o *KbExtractField) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *KbExtractField) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *KbExtractField) SetDescription(v string)`

SetDescription sets Description field to given value.

### HasDescription

`func (o *KbExtractField) HasDescription() bool`

HasDescription returns a boolean if a field has been set.

### GetSection

`func (o *KbExtractField) GetSection() string`

GetSection returns the Section field if non-nil, zero value otherwise.

### GetSectionOk

`func (o *KbExtractField) GetSectionOk() (*string, bool)`

GetSectionOk returns a tuple with the Section field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSection

`func (o *KbExtractField) SetSection(v string)`

SetSection sets Section field to given value.

### HasSection

`func (o *KbExtractField) HasSection() bool`

HasSection returns a boolean if a field has been set.

### GetType

`func (o *KbExtractField) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *KbExtractField) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *KbExtractField) SetType(v string)`

SetType sets Type field to given value.

### HasType

`func (o *KbExtractField) HasType() bool`

HasType returns a boolean if a field has been set.

### GetValues

`func (o *KbExtractField) GetValues() []string`

GetValues returns the Values field if non-nil, zero value otherwise.

### GetValuesOk

`func (o *KbExtractField) GetValuesOk() (*[]string, bool)`

GetValuesOk returns a tuple with the Values field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetValues

`func (o *KbExtractField) SetValues(v []string)`

SetValues sets Values field to given value.

### HasValues

`func (o *KbExtractField) HasValues() bool`

HasValues returns a boolean if a field has been set.

### GetMany

`func (o *KbExtractField) GetMany() bool`

GetMany returns the Many field if non-nil, zero value otherwise.

### GetManyOk

`func (o *KbExtractField) GetManyOk() (*bool, bool)`

GetManyOk returns a tuple with the Many field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMany

`func (o *KbExtractField) SetMany(v bool)`

SetMany sets Many field to given value.

### HasMany

`func (o *KbExtractField) HasMany() bool`

HasMany returns a boolean if a field has been set.

### GetMin

`func (o *KbExtractField) GetMin() float32`

GetMin returns the Min field if non-nil, zero value otherwise.

### GetMinOk

`func (o *KbExtractField) GetMinOk() (*float32, bool)`

GetMinOk returns a tuple with the Min field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMin

`func (o *KbExtractField) SetMin(v float32)`

SetMin sets Min field to given value.

### HasMin

`func (o *KbExtractField) HasMin() bool`

HasMin returns a boolean if a field has been set.

### GetMax

`func (o *KbExtractField) GetMax() float32`

GetMax returns the Max field if non-nil, zero value otherwise.

### GetMaxOk

`func (o *KbExtractField) GetMaxOk() (*float32, bool)`

GetMaxOk returns a tuple with the Max field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMax

`func (o *KbExtractField) SetMax(v float32)`

SetMax sets Max field to given value.

### HasMax

`func (o *KbExtractField) HasMax() bool`

HasMax returns a boolean if a field has been set.

### GetUnit

`func (o *KbExtractField) GetUnit() string`

GetUnit returns the Unit field if non-nil, zero value otherwise.

### GetUnitOk

`func (o *KbExtractField) GetUnitOk() (*string, bool)`

GetUnitOk returns a tuple with the Unit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnit

`func (o *KbExtractField) SetUnit(v string)`

SetUnit sets Unit field to given value.

### HasUnit

`func (o *KbExtractField) HasUnit() bool`

HasUnit returns a boolean if a field has been set.

### GetTerms

`func (o *KbExtractField) GetTerms() []string`

GetTerms returns the Terms field if non-nil, zero value otherwise.

### GetTermsOk

`func (o *KbExtractField) GetTermsOk() (*[]string, bool)`

GetTermsOk returns a tuple with the Terms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTerms

`func (o *KbExtractField) SetTerms(v []string)`

SetTerms sets Terms field to given value.

### HasTerms

`func (o *KbExtractField) HasTerms() bool`

HasTerms returns a boolean if a field has been set.

### GetAvoid

`func (o *KbExtractField) GetAvoid() []string`

GetAvoid returns the Avoid field if non-nil, zero value otherwise.

### GetAvoidOk

`func (o *KbExtractField) GetAvoidOk() (*[]string, bool)`

GetAvoidOk returns a tuple with the Avoid field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvoid

`func (o *KbExtractField) SetAvoid(v []string)`

SetAvoid sets Avoid field to given value.

### HasAvoid

`func (o *KbExtractField) HasAvoid() bool`

HasAvoid returns a boolean if a field has been set.

### GetHeadings

`func (o *KbExtractField) GetHeadings() []string`

GetHeadings returns the Headings field if non-nil, zero value otherwise.

### GetHeadingsOk

`func (o *KbExtractField) GetHeadingsOk() (*[]string, bool)`

GetHeadingsOk returns a tuple with the Headings field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeadings

`func (o *KbExtractField) SetHeadings(v []string)`

SetHeadings sets Headings field to given value.

### HasHeadings

`func (o *KbExtractField) HasHeadings() bool`

HasHeadings returns a boolean if a field has been set.

### GetGuide

`func (o *KbExtractField) GetGuide() string`

GetGuide returns the Guide field if non-nil, zero value otherwise.

### GetGuideOk

`func (o *KbExtractField) GetGuideOk() (*string, bool)`

GetGuideOk returns a tuple with the Guide field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuide

`func (o *KbExtractField) SetGuide(v string)`

SetGuide sets Guide field to given value.

### HasGuide

`func (o *KbExtractField) HasGuide() bool`

HasGuide returns a boolean if a field has been set.

### GetSameAs

`func (o *KbExtractField) GetSameAs() string`

GetSameAs returns the SameAs field if non-nil, zero value otherwise.

### GetSameAsOk

`func (o *KbExtractField) GetSameAsOk() (*string, bool)`

GetSameAsOk returns a tuple with the SameAs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSameAs

`func (o *KbExtractField) SetSameAs(v string)`

SetSameAs sets SameAs field to given value.

### HasSameAs

`func (o *KbExtractField) HasSameAs() bool`

HasSameAs returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


