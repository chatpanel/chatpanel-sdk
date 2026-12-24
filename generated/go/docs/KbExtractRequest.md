# KbExtractRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Schema** | Pointer to **map[string]interface{}** | Any JSON Schema; its leaves are the fields, each &#x60;id&#x60; its path (&#x60;fees[].amount&#x60;). &#x60;x-unit&#x60;, &#x60;x-terms&#x60; (the words documents use), &#x60;x-avoid&#x60; (what it is mistaken for), &#x60;x-guide&#x60; (how to read it), &#x60;x-headings&#x60; (the headings it is usually set out under) and &#x60;x-same-as&#x60; (the path of the field it repeats) are read too. | [optional] 
**Fields** | Pointer to [**[]KbExtractField**](KbExtractField.md) |  | [optional] 
**Catalog** | Pointer to [**KbCatalog**](KbCatalog.md) |  | [optional] 
**Groups** | Pointer to **[]string** | From a catalog: only the fields of these groups. | [optional] 
**Roles** | Pointer to **[]string** | From a catalog: only the fields these roles read. | [optional] 
**Core** | Pointer to **bool** | From a catalog: only the ones marked &#x60;core&#x60;. | [optional] [default to false]
**Only** | Pointer to **[]string** | Only these: an id and everything under it, a pattern (&#x60;*.amount&#x60;), or a section&#39;s title (gateway 0.204.0+). A name that is no field is an error, never an empty run. | [optional] 
**Cases** | Pointer to [**[]KbExtractRequestCasesInner**](KbExtractRequestCasesInner.md) | What every field is wanted for — plans, regions, models: a name, or &#x60;{ id, names, places }&#x60; where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+). | [optional] 
**Scope** | Pointer to **string** | What every field is about, in the documents&#39; words — searched, and told to the model. | [optional] 
**Model** | Pointer to **string** | A model (from &#x60;GET /v1/models&#x60;) that reads; token-gated. None: the map of evidence. | [optional] 
**Steps** | Pointer to [**KbExtractRequestSteps**](KbExtractRequestSteps.md) |  | [optional] 
**Stream** | Pointer to **bool** | Send each step and each field as it happens. | [optional] [default to false]
**CheckModel** | Pointer to **string** | Another model for the second look — a very small one calls all its own values right. | [optional] 
**Docs** | Pointer to **[]string** | Only these documents. | [optional] 
**Filters** | Pointer to [**KbFilters**](KbFilters.md) |  | [optional] 
**Prefer** | Pointer to [**[]KbPreferGroup**](KbPreferGroup.md) | The order of authority, over the base&#39;s own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an &#x60;always&#x60; group in any case. | [optional] 
**Passages** | Pointer to **int32** | Read at a time; the next as many when those state nothing, or while a field of many values still gains some. | [optional] [default to 5]
**Seek** | Pointer to **int32** | When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+). | [optional] [default to 2]
**Follow** | Pointer to **int32** | How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in &#x60;report.needs&#x60;. | [optional] [default to 2]
**RefWords** | Pointer to **[]string** | More kinds of document these texts name by number, as they write them: &#x60;Technical Memo&#x60;. | [optional] 
**Parallel** | Pointer to **int32** |  | [optional] [default to 1]

## Methods

### NewKbExtractRequest

`func NewKbExtractRequest() *KbExtractRequest`

NewKbExtractRequest instantiates a new KbExtractRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbExtractRequestWithDefaults

`func NewKbExtractRequestWithDefaults() *KbExtractRequest`

NewKbExtractRequestWithDefaults instantiates a new KbExtractRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSchema

`func (o *KbExtractRequest) GetSchema() map[string]interface{}`

GetSchema returns the Schema field if non-nil, zero value otherwise.

### GetSchemaOk

`func (o *KbExtractRequest) GetSchemaOk() (*map[string]interface{}, bool)`

GetSchemaOk returns a tuple with the Schema field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSchema

`func (o *KbExtractRequest) SetSchema(v map[string]interface{})`

SetSchema sets Schema field to given value.

### HasSchema

`func (o *KbExtractRequest) HasSchema() bool`

HasSchema returns a boolean if a field has been set.

### GetFields

`func (o *KbExtractRequest) GetFields() []KbExtractField`

GetFields returns the Fields field if non-nil, zero value otherwise.

### GetFieldsOk

`func (o *KbExtractRequest) GetFieldsOk() (*[]KbExtractField, bool)`

GetFieldsOk returns a tuple with the Fields field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFields

`func (o *KbExtractRequest) SetFields(v []KbExtractField)`

SetFields sets Fields field to given value.

### HasFields

`func (o *KbExtractRequest) HasFields() bool`

HasFields returns a boolean if a field has been set.

### GetCatalog

`func (o *KbExtractRequest) GetCatalog() KbCatalog`

GetCatalog returns the Catalog field if non-nil, zero value otherwise.

### GetCatalogOk

`func (o *KbExtractRequest) GetCatalogOk() (*KbCatalog, bool)`

GetCatalogOk returns a tuple with the Catalog field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCatalog

`func (o *KbExtractRequest) SetCatalog(v KbCatalog)`

SetCatalog sets Catalog field to given value.

### HasCatalog

`func (o *KbExtractRequest) HasCatalog() bool`

HasCatalog returns a boolean if a field has been set.

### GetGroups

`func (o *KbExtractRequest) GetGroups() []string`

GetGroups returns the Groups field if non-nil, zero value otherwise.

### GetGroupsOk

`func (o *KbExtractRequest) GetGroupsOk() (*[]string, bool)`

GetGroupsOk returns a tuple with the Groups field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroups

`func (o *KbExtractRequest) SetGroups(v []string)`

SetGroups sets Groups field to given value.

### HasGroups

`func (o *KbExtractRequest) HasGroups() bool`

HasGroups returns a boolean if a field has been set.

### GetRoles

`func (o *KbExtractRequest) GetRoles() []string`

GetRoles returns the Roles field if non-nil, zero value otherwise.

### GetRolesOk

`func (o *KbExtractRequest) GetRolesOk() (*[]string, bool)`

GetRolesOk returns a tuple with the Roles field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRoles

`func (o *KbExtractRequest) SetRoles(v []string)`

SetRoles sets Roles field to given value.

### HasRoles

`func (o *KbExtractRequest) HasRoles() bool`

HasRoles returns a boolean if a field has been set.

### GetCore

`func (o *KbExtractRequest) GetCore() bool`

GetCore returns the Core field if non-nil, zero value otherwise.

### GetCoreOk

`func (o *KbExtractRequest) GetCoreOk() (*bool, bool)`

GetCoreOk returns a tuple with the Core field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCore

`func (o *KbExtractRequest) SetCore(v bool)`

SetCore sets Core field to given value.

### HasCore

`func (o *KbExtractRequest) HasCore() bool`

HasCore returns a boolean if a field has been set.

### GetOnly

`func (o *KbExtractRequest) GetOnly() []string`

GetOnly returns the Only field if non-nil, zero value otherwise.

### GetOnlyOk

`func (o *KbExtractRequest) GetOnlyOk() (*[]string, bool)`

GetOnlyOk returns a tuple with the Only field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnly

`func (o *KbExtractRequest) SetOnly(v []string)`

SetOnly sets Only field to given value.

### HasOnly

`func (o *KbExtractRequest) HasOnly() bool`

HasOnly returns a boolean if a field has been set.

### GetCases

`func (o *KbExtractRequest) GetCases() []KbExtractRequestCasesInner`

GetCases returns the Cases field if non-nil, zero value otherwise.

### GetCasesOk

`func (o *KbExtractRequest) GetCasesOk() (*[]KbExtractRequestCasesInner, bool)`

GetCasesOk returns a tuple with the Cases field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCases

`func (o *KbExtractRequest) SetCases(v []KbExtractRequestCasesInner)`

SetCases sets Cases field to given value.

### HasCases

`func (o *KbExtractRequest) HasCases() bool`

HasCases returns a boolean if a field has been set.

### GetScope

`func (o *KbExtractRequest) GetScope() string`

GetScope returns the Scope field if non-nil, zero value otherwise.

### GetScopeOk

`func (o *KbExtractRequest) GetScopeOk() (*string, bool)`

GetScopeOk returns a tuple with the Scope field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScope

`func (o *KbExtractRequest) SetScope(v string)`

SetScope sets Scope field to given value.

### HasScope

`func (o *KbExtractRequest) HasScope() bool`

HasScope returns a boolean if a field has been set.

### GetModel

`func (o *KbExtractRequest) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *KbExtractRequest) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *KbExtractRequest) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *KbExtractRequest) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetSteps

`func (o *KbExtractRequest) GetSteps() KbExtractRequestSteps`

GetSteps returns the Steps field if non-nil, zero value otherwise.

### GetStepsOk

`func (o *KbExtractRequest) GetStepsOk() (*KbExtractRequestSteps, bool)`

GetStepsOk returns a tuple with the Steps field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSteps

`func (o *KbExtractRequest) SetSteps(v KbExtractRequestSteps)`

SetSteps sets Steps field to given value.

### HasSteps

`func (o *KbExtractRequest) HasSteps() bool`

HasSteps returns a boolean if a field has been set.

### GetStream

`func (o *KbExtractRequest) GetStream() bool`

GetStream returns the Stream field if non-nil, zero value otherwise.

### GetStreamOk

`func (o *KbExtractRequest) GetStreamOk() (*bool, bool)`

GetStreamOk returns a tuple with the Stream field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStream

`func (o *KbExtractRequest) SetStream(v bool)`

SetStream sets Stream field to given value.

### HasStream

`func (o *KbExtractRequest) HasStream() bool`

HasStream returns a boolean if a field has been set.

### GetCheckModel

`func (o *KbExtractRequest) GetCheckModel() string`

GetCheckModel returns the CheckModel field if non-nil, zero value otherwise.

### GetCheckModelOk

`func (o *KbExtractRequest) GetCheckModelOk() (*string, bool)`

GetCheckModelOk returns a tuple with the CheckModel field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCheckModel

`func (o *KbExtractRequest) SetCheckModel(v string)`

SetCheckModel sets CheckModel field to given value.

### HasCheckModel

`func (o *KbExtractRequest) HasCheckModel() bool`

HasCheckModel returns a boolean if a field has been set.

### GetDocs

`func (o *KbExtractRequest) GetDocs() []string`

GetDocs returns the Docs field if non-nil, zero value otherwise.

### GetDocsOk

`func (o *KbExtractRequest) GetDocsOk() (*[]string, bool)`

GetDocsOk returns a tuple with the Docs field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDocs

`func (o *KbExtractRequest) SetDocs(v []string)`

SetDocs sets Docs field to given value.

### HasDocs

`func (o *KbExtractRequest) HasDocs() bool`

HasDocs returns a boolean if a field has been set.

### GetFilters

`func (o *KbExtractRequest) GetFilters() KbFilters`

GetFilters returns the Filters field if non-nil, zero value otherwise.

### GetFiltersOk

`func (o *KbExtractRequest) GetFiltersOk() (*KbFilters, bool)`

GetFiltersOk returns a tuple with the Filters field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFilters

`func (o *KbExtractRequest) SetFilters(v KbFilters)`

SetFilters sets Filters field to given value.

### HasFilters

`func (o *KbExtractRequest) HasFilters() bool`

HasFilters returns a boolean if a field has been set.

### GetPrefer

`func (o *KbExtractRequest) GetPrefer() []KbPreferGroup`

GetPrefer returns the Prefer field if non-nil, zero value otherwise.

### GetPreferOk

`func (o *KbExtractRequest) GetPreferOk() (*[]KbPreferGroup, bool)`

GetPreferOk returns a tuple with the Prefer field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPrefer

`func (o *KbExtractRequest) SetPrefer(v []KbPreferGroup)`

SetPrefer sets Prefer field to given value.

### HasPrefer

`func (o *KbExtractRequest) HasPrefer() bool`

HasPrefer returns a boolean if a field has been set.

### GetPassages

`func (o *KbExtractRequest) GetPassages() int32`

GetPassages returns the Passages field if non-nil, zero value otherwise.

### GetPassagesOk

`func (o *KbExtractRequest) GetPassagesOk() (*int32, bool)`

GetPassagesOk returns a tuple with the Passages field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPassages

`func (o *KbExtractRequest) SetPassages(v int32)`

SetPassages sets Passages field to given value.

### HasPassages

`func (o *KbExtractRequest) HasPassages() bool`

HasPassages returns a boolean if a field has been set.

### GetSeek

`func (o *KbExtractRequest) GetSeek() int32`

GetSeek returns the Seek field if non-nil, zero value otherwise.

### GetSeekOk

`func (o *KbExtractRequest) GetSeekOk() (*int32, bool)`

GetSeekOk returns a tuple with the Seek field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeek

`func (o *KbExtractRequest) SetSeek(v int32)`

SetSeek sets Seek field to given value.

### HasSeek

`func (o *KbExtractRequest) HasSeek() bool`

HasSeek returns a boolean if a field has been set.

### GetFollow

`func (o *KbExtractRequest) GetFollow() int32`

GetFollow returns the Follow field if non-nil, zero value otherwise.

### GetFollowOk

`func (o *KbExtractRequest) GetFollowOk() (*int32, bool)`

GetFollowOk returns a tuple with the Follow field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFollow

`func (o *KbExtractRequest) SetFollow(v int32)`

SetFollow sets Follow field to given value.

### HasFollow

`func (o *KbExtractRequest) HasFollow() bool`

HasFollow returns a boolean if a field has been set.

### GetRefWords

`func (o *KbExtractRequest) GetRefWords() []string`

GetRefWords returns the RefWords field if non-nil, zero value otherwise.

### GetRefWordsOk

`func (o *KbExtractRequest) GetRefWordsOk() (*[]string, bool)`

GetRefWordsOk returns a tuple with the RefWords field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRefWords

`func (o *KbExtractRequest) SetRefWords(v []string)`

SetRefWords sets RefWords field to given value.

### HasRefWords

`func (o *KbExtractRequest) HasRefWords() bool`

HasRefWords returns a boolean if a field has been set.

### GetParallel

`func (o *KbExtractRequest) GetParallel() int32`

GetParallel returns the Parallel field if non-nil, zero value otherwise.

### GetParallelOk

`func (o *KbExtractRequest) GetParallelOk() (*int32, bool)`

GetParallelOk returns a tuple with the Parallel field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetParallel

`func (o *KbExtractRequest) SetParallel(v int32)`

SetParallel sets Parallel field to given value.

### HasParallel

`func (o *KbExtractRequest) HasParallel() bool`

HasParallel returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


