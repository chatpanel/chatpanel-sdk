# HistoryLinks200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Ready** | **bool** |  | 
**V** | Pointer to **int32** | The version of the rule that made them. | [optional] 
**Links** | **[][]interface{}** | &#x60;[id, other id, strength]&#x60;, each pair once. | 
**Groups** | [**[]HistoryLinks200ResponseGroupsInner**](HistoryLinks200ResponseGroupsInner.md) |  | 

## Methods

### NewHistoryLinks200Response

`func NewHistoryLinks200Response(ok bool, ready bool, links [][]interface{}, groups []HistoryLinks200ResponseGroupsInner, ) *HistoryLinks200Response`

NewHistoryLinks200Response instantiates a new HistoryLinks200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewHistoryLinks200ResponseWithDefaults

`func NewHistoryLinks200ResponseWithDefaults() *HistoryLinks200Response`

NewHistoryLinks200ResponseWithDefaults instantiates a new HistoryLinks200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *HistoryLinks200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *HistoryLinks200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *HistoryLinks200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetReady

`func (o *HistoryLinks200Response) GetReady() bool`

GetReady returns the Ready field if non-nil, zero value otherwise.

### GetReadyOk

`func (o *HistoryLinks200Response) GetReadyOk() (*bool, bool)`

GetReadyOk returns a tuple with the Ready field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReady

`func (o *HistoryLinks200Response) SetReady(v bool)`

SetReady sets Ready field to given value.


### GetV

`func (o *HistoryLinks200Response) GetV() int32`

GetV returns the V field if non-nil, zero value otherwise.

### GetVOk

`func (o *HistoryLinks200Response) GetVOk() (*int32, bool)`

GetVOk returns a tuple with the V field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetV

`func (o *HistoryLinks200Response) SetV(v int32)`

SetV sets V field to given value.

### HasV

`func (o *HistoryLinks200Response) HasV() bool`

HasV returns a boolean if a field has been set.

### GetLinks

`func (o *HistoryLinks200Response) GetLinks() [][]interface{}`

GetLinks returns the Links field if non-nil, zero value otherwise.

### GetLinksOk

`func (o *HistoryLinks200Response) GetLinksOk() (*[][]interface{}, bool)`

GetLinksOk returns a tuple with the Links field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLinks

`func (o *HistoryLinks200Response) SetLinks(v [][]interface{})`

SetLinks sets Links field to given value.


### GetGroups

`func (o *HistoryLinks200Response) GetGroups() []HistoryLinks200ResponseGroupsInner`

GetGroups returns the Groups field if non-nil, zero value otherwise.

### GetGroupsOk

`func (o *HistoryLinks200Response) GetGroupsOk() (*[]HistoryLinks200ResponseGroupsInner, bool)`

GetGroupsOk returns a tuple with the Groups field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGroups

`func (o *HistoryLinks200Response) SetGroups(v []HistoryLinks200ResponseGroupsInner)`

SetGroups sets Groups field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


