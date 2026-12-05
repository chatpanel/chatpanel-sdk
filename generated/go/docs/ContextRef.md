# ContextRef

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Key** | **string** | &#x60;&lt;type&gt;:&lt;id&gt;&#x60;. | 
**Type** | **string** |  | 
**Id** | Pointer to **string** |  | [optional] 
**Name** | Pointer to **string** |  | [optional] 
**Provider** | Pointer to **string** |  | [optional] 
**NoAccess** | Pointer to **string** | Overrides the context&#39;s choice for this ref. | [optional] 
**Locked** | Pointer to **bool** | The caller cannot open it in its own system; only its name is shown. | [optional] 
**At** | Pointer to **int64** |  | [optional] 

## Methods

### NewContextRef

`func NewContextRef(key string, type_ string, ) *ContextRef`

NewContextRef instantiates a new ContextRef object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextRefWithDefaults

`func NewContextRefWithDefaults() *ContextRef`

NewContextRefWithDefaults instantiates a new ContextRef object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKey

`func (o *ContextRef) GetKey() string`

GetKey returns the Key field if non-nil, zero value otherwise.

### GetKeyOk

`func (o *ContextRef) GetKeyOk() (*string, bool)`

GetKeyOk returns a tuple with the Key field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKey

`func (o *ContextRef) SetKey(v string)`

SetKey sets Key field to given value.


### GetType

`func (o *ContextRef) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ContextRef) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ContextRef) SetType(v string)`

SetType sets Type field to given value.


### GetId

`func (o *ContextRef) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ContextRef) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ContextRef) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *ContextRef) HasId() bool`

HasId returns a boolean if a field has been set.

### GetName

`func (o *ContextRef) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ContextRef) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ContextRef) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *ContextRef) HasName() bool`

HasName returns a boolean if a field has been set.

### GetProvider

`func (o *ContextRef) GetProvider() string`

GetProvider returns the Provider field if non-nil, zero value otherwise.

### GetProviderOk

`func (o *ContextRef) GetProviderOk() (*string, bool)`

GetProviderOk returns a tuple with the Provider field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetProvider

`func (o *ContextRef) SetProvider(v string)`

SetProvider sets Provider field to given value.

### HasProvider

`func (o *ContextRef) HasProvider() bool`

HasProvider returns a boolean if a field has been set.

### GetNoAccess

`func (o *ContextRef) GetNoAccess() string`

GetNoAccess returns the NoAccess field if non-nil, zero value otherwise.

### GetNoAccessOk

`func (o *ContextRef) GetNoAccessOk() (*string, bool)`

GetNoAccessOk returns a tuple with the NoAccess field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNoAccess

`func (o *ContextRef) SetNoAccess(v string)`

SetNoAccess sets NoAccess field to given value.

### HasNoAccess

`func (o *ContextRef) HasNoAccess() bool`

HasNoAccess returns a boolean if a field has been set.

### GetLocked

`func (o *ContextRef) GetLocked() bool`

GetLocked returns the Locked field if non-nil, zero value otherwise.

### GetLockedOk

`func (o *ContextRef) GetLockedOk() (*bool, bool)`

GetLockedOk returns a tuple with the Locked field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetLocked

`func (o *ContextRef) SetLocked(v bool)`

SetLocked sets Locked field to given value.

### HasLocked

`func (o *ContextRef) HasLocked() bool`

HasLocked returns a boolean if a field has been set.

### GetAt

`func (o *ContextRef) GetAt() int64`

GetAt returns the At field if non-nil, zero value otherwise.

### GetAtOk

`func (o *ContextRef) GetAtOk() (*int64, bool)`

GetAtOk returns a tuple with the At field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAt

`func (o *ContextRef) SetAt(v int64)`

SetAt sets At field to given value.

### HasAt

`func (o *ContextRef) HasAt() bool`

HasAt returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


