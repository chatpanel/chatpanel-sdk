# SmartSearchRequestAllOfFacets

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**People** | Pointer to **[]string** | Names as spoken (first or full). | [optional] 
**Self** | Pointer to **bool** | The person asking (\&quot;what did I promise\&quot;). | [optional] 
**Says** | Pointer to **[]string** |  | [optional] 
**Owes** | Pointer to **bool** | The people named owe something (an action item assigned to them). | [optional] 
**Topics** | Pointer to **[]string** |  | [optional] 
**Contains** | Pointer to **[]string** |  | [optional] 
**Kind** | Pointer to **string** |  | [optional] 
**Terms** | Pointer to **[]string** | Words the matching line should carry. | [optional] 
**Mode** | Pointer to **string** |  | [optional] [default to "boost"]

## Methods

### NewSmartSearchRequestAllOfFacets

`func NewSmartSearchRequestAllOfFacets() *SmartSearchRequestAllOfFacets`

NewSmartSearchRequestAllOfFacets instantiates a new SmartSearchRequestAllOfFacets object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSmartSearchRequestAllOfFacetsWithDefaults

`func NewSmartSearchRequestAllOfFacetsWithDefaults() *SmartSearchRequestAllOfFacets`

NewSmartSearchRequestAllOfFacetsWithDefaults instantiates a new SmartSearchRequestAllOfFacets object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPeople

`func (o *SmartSearchRequestAllOfFacets) GetPeople() []string`

GetPeople returns the People field if non-nil, zero value otherwise.

### GetPeopleOk

`func (o *SmartSearchRequestAllOfFacets) GetPeopleOk() (*[]string, bool)`

GetPeopleOk returns a tuple with the People field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPeople

`func (o *SmartSearchRequestAllOfFacets) SetPeople(v []string)`

SetPeople sets People field to given value.

### HasPeople

`func (o *SmartSearchRequestAllOfFacets) HasPeople() bool`

HasPeople returns a boolean if a field has been set.

### GetSelf

`func (o *SmartSearchRequestAllOfFacets) GetSelf() bool`

GetSelf returns the Self field if non-nil, zero value otherwise.

### GetSelfOk

`func (o *SmartSearchRequestAllOfFacets) GetSelfOk() (*bool, bool)`

GetSelfOk returns a tuple with the Self field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSelf

`func (o *SmartSearchRequestAllOfFacets) SetSelf(v bool)`

SetSelf sets Self field to given value.

### HasSelf

`func (o *SmartSearchRequestAllOfFacets) HasSelf() bool`

HasSelf returns a boolean if a field has been set.

### GetSays

`func (o *SmartSearchRequestAllOfFacets) GetSays() []string`

GetSays returns the Says field if non-nil, zero value otherwise.

### GetSaysOk

`func (o *SmartSearchRequestAllOfFacets) GetSaysOk() (*[]string, bool)`

GetSaysOk returns a tuple with the Says field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSays

`func (o *SmartSearchRequestAllOfFacets) SetSays(v []string)`

SetSays sets Says field to given value.

### HasSays

`func (o *SmartSearchRequestAllOfFacets) HasSays() bool`

HasSays returns a boolean if a field has been set.

### GetOwes

`func (o *SmartSearchRequestAllOfFacets) GetOwes() bool`

GetOwes returns the Owes field if non-nil, zero value otherwise.

### GetOwesOk

`func (o *SmartSearchRequestAllOfFacets) GetOwesOk() (*bool, bool)`

GetOwesOk returns a tuple with the Owes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOwes

`func (o *SmartSearchRequestAllOfFacets) SetOwes(v bool)`

SetOwes sets Owes field to given value.

### HasOwes

`func (o *SmartSearchRequestAllOfFacets) HasOwes() bool`

HasOwes returns a boolean if a field has been set.

### GetTopics

`func (o *SmartSearchRequestAllOfFacets) GetTopics() []string`

GetTopics returns the Topics field if non-nil, zero value otherwise.

### GetTopicsOk

`func (o *SmartSearchRequestAllOfFacets) GetTopicsOk() (*[]string, bool)`

GetTopicsOk returns a tuple with the Topics field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTopics

`func (o *SmartSearchRequestAllOfFacets) SetTopics(v []string)`

SetTopics sets Topics field to given value.

### HasTopics

`func (o *SmartSearchRequestAllOfFacets) HasTopics() bool`

HasTopics returns a boolean if a field has been set.

### GetContains

`func (o *SmartSearchRequestAllOfFacets) GetContains() []string`

GetContains returns the Contains field if non-nil, zero value otherwise.

### GetContainsOk

`func (o *SmartSearchRequestAllOfFacets) GetContainsOk() (*[]string, bool)`

GetContainsOk returns a tuple with the Contains field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetContains

`func (o *SmartSearchRequestAllOfFacets) SetContains(v []string)`

SetContains sets Contains field to given value.

### HasContains

`func (o *SmartSearchRequestAllOfFacets) HasContains() bool`

HasContains returns a boolean if a field has been set.

### GetKind

`func (o *SmartSearchRequestAllOfFacets) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *SmartSearchRequestAllOfFacets) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *SmartSearchRequestAllOfFacets) SetKind(v string)`

SetKind sets Kind field to given value.

### HasKind

`func (o *SmartSearchRequestAllOfFacets) HasKind() bool`

HasKind returns a boolean if a field has been set.

### GetTerms

`func (o *SmartSearchRequestAllOfFacets) GetTerms() []string`

GetTerms returns the Terms field if non-nil, zero value otherwise.

### GetTermsOk

`func (o *SmartSearchRequestAllOfFacets) GetTermsOk() (*[]string, bool)`

GetTermsOk returns a tuple with the Terms field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTerms

`func (o *SmartSearchRequestAllOfFacets) SetTerms(v []string)`

SetTerms sets Terms field to given value.

### HasTerms

`func (o *SmartSearchRequestAllOfFacets) HasTerms() bool`

HasTerms returns a boolean if a field has been set.

### GetMode

`func (o *SmartSearchRequestAllOfFacets) GetMode() string`

GetMode returns the Mode field if non-nil, zero value otherwise.

### GetModeOk

`func (o *SmartSearchRequestAllOfFacets) GetModeOk() (*string, bool)`

GetModeOk returns a tuple with the Mode field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMode

`func (o *SmartSearchRequestAllOfFacets) SetMode(v string)`

SetMode sets Mode field to given value.

### HasMode

`func (o *SmartSearchRequestAllOfFacets) HasMode() bool`

HasMode returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


