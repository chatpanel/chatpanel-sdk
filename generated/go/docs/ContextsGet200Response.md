# ContextsGet200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Context** | [**Context**](Context.md) |  | 
**Items** | [**[]ContextsGet200ResponseItemsInner**](ContextsGet200ResponseItemsInner.md) |  | 

## Methods

### NewContextsGet200Response

`func NewContextsGet200Response(ok bool, context Context, items []ContextsGet200ResponseItemsInner, ) *ContextsGet200Response`

NewContextsGet200Response instantiates a new ContextsGet200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextsGet200ResponseWithDefaults

`func NewContextsGet200ResponseWithDefaults() *ContextsGet200Response`

NewContextsGet200ResponseWithDefaults instantiates a new ContextsGet200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOk

`func (o *ContextsGet200Response) GetOk() bool`

GetOk returns the Ok field if non-nil, zero value otherwise.

### GetOkOk

`func (o *ContextsGet200Response) GetOkOk() (*bool, bool)`

GetOkOk returns a tuple with the Ok field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOk

`func (o *ContextsGet200Response) SetOk(v bool)`

SetOk sets Ok field to given value.


### GetContext

`func (o *ContextsGet200Response) GetContext() Context`

GetContext returns the Context field if non-nil, zero value otherwise.

### GetContextOk

`func (o *ContextsGet200Response) GetContextOk() (*Context, bool)`

GetContextOk returns a tuple with the Context field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetContext

`func (o *ContextsGet200Response) SetContext(v Context)`

SetContext sets Context field to given value.


### GetItems

`func (o *ContextsGet200Response) GetItems() []ContextsGet200ResponseItemsInner`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *ContextsGet200Response) GetItemsOk() (*[]ContextsGet200ResponseItemsInner, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *ContextsGet200Response) SetItems(v []ContextsGet200ResponseItemsInner)`

SetItems sets Items field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


