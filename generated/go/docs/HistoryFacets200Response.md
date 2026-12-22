# HistoryFacets200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Id** | **string** |  | 
**Facets** | Pointer to **map[string]interface{}** | The compact facets stored for search (people, says, saysBy, contains, topics, acts). | [optional] 
**Guide** | [**RecordGuide**](RecordGuide.md) |  | 

## Methods

### NewHistoryFacets200Response

`func NewHistoryFacets200Response(ok bool, id string, guide RecordGuide, ) *HistoryFacets200Response`

NewHistoryFacets200Response instantiates a new HistoryFacets200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewHistoryFacets200ResponseWithDefaults

`func NewHistoryFacets200ResponseWithDefaults() *HistoryFacets200Response`

NewHistoryFacets200ResponseWithDefaults instantiates a new HistoryFacets200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *HistoryFacets200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *HistoryFacets200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *HistoryFacets200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetId

`func (o *HistoryFacets200Response) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *HistoryFacets200Response) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *HistoryFacets200Response) SetId(v string)`

SetId sets Id field to given value.


### GetFacets

`func (o *HistoryFacets200Response) GetFacets() map[string]*interface{}`

GetFacets returns the Facets field if non-nil, zero value otherwise.

### GetFacetsOk

`func (o *HistoryFacets200Response) GetFacetsOk() (*map[string]*interface{}, bool)`

GetFacetsOk returns a tuple with the Facets field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFacets

`func (o *HistoryFacets200Response) SetFacets(v map[string]*interface{})`

SetFacets sets Facets field to given value.

### HasFacets

`func (o *HistoryFacets200Response) HasFacets() bool`

HasFacets returns a boolean if a field has been set.

### SetFacetsNil

`func (o *HistoryFacets200Response) SetFacetsNil(b bool)`

 SetFacetsNil sets the value for Facets to be an explicit nil

### UnsetFacets
`func (o *HistoryFacets200Response) UnsetFacets()`

UnsetFacets ensures that no value is present for Facets, not even an explicit nil
### GetGuide

`func (o *HistoryFacets200Response) GetGuide() RecordGuide`

GetGuide returns the Guide field if non-nil, zero value otherwise.

### GetGuideOk

`func (o *HistoryFacets200Response) GetGuideOk() (*RecordGuide, bool)`

GetGuideOk returns a tuple with the Guide field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGuide

`func (o *HistoryFacets200Response) SetGuide(v RecordGuide)`

SetGuide sets Guide field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


