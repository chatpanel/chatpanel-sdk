# ContextProviderListProvidersInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Kind** | Pointer to **string** |  | [optional] 
**Type** | **string** |  | 
**Source** | Pointer to **string** | What to put in &#x60;sources&#x60;. | [optional] 
**Name** | Pointer to **string** |  | [optional] 
**Configured** | Pointer to **bool** |  | [optional] 
**Enabled** | Pointer to **bool** |  | [optional] 
**Remote** | Pointer to **bool** |  | [optional] 
**Host** | Pointer to **string** |  | [optional] 
**HasKey** | Pointer to **bool** |  | [optional] 
**HasToken** | Pointer to **bool** |  | [optional] 
**Trusted** | Pointer to **bool** |  | [optional] 

## Methods

### NewContextProviderListProvidersInner

`func NewContextProviderListProvidersInner(id string, type_ string, ) *ContextProviderListProvidersInner`

NewContextProviderListProvidersInner instantiates a new ContextProviderListProvidersInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewContextProviderListProvidersInnerWithDefaults

`func NewContextProviderListProvidersInnerWithDefaults() *ContextProviderListProvidersInner`

NewContextProviderListProvidersInnerWithDefaults instantiates a new ContextProviderListProvidersInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *ContextProviderListProvidersInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ContextProviderListProvidersInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ContextProviderListProvidersInner) SetId(v string)`

SetId sets Id field to given value.


### GetKind

`func (o *ContextProviderListProvidersInner) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *ContextProviderListProvidersInner) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *ContextProviderListProvidersInner) SetKind(v string)`

SetKind sets Kind field to given value.

### HasKind

`func (o *ContextProviderListProvidersInner) HasKind() bool`

HasKind returns a boolean if a field has been set.

### GetType

`func (o *ContextProviderListProvidersInner) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ContextProviderListProvidersInner) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ContextProviderListProvidersInner) SetType(v string)`

SetType sets Type field to given value.


### GetSource

`func (o *ContextProviderListProvidersInner) GetSource() string`

GetSource returns the Source field if non-nil, zero value otherwise.

### GetSourceOk

`func (o *ContextProviderListProvidersInner) GetSourceOk() (*string, bool)`

GetSourceOk returns a tuple with the Source field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSource

`func (o *ContextProviderListProvidersInner) SetSource(v string)`

SetSource sets Source field to given value.

### HasSource

`func (o *ContextProviderListProvidersInner) HasSource() bool`

HasSource returns a boolean if a field has been set.

### GetName

`func (o *ContextProviderListProvidersInner) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ContextProviderListProvidersInner) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ContextProviderListProvidersInner) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *ContextProviderListProvidersInner) HasName() bool`

HasName returns a boolean if a field has been set.

### GetConfigured

`func (o *ContextProviderListProvidersInner) GetConfigured() bool`

GetConfigured returns the Configured field if non-nil, zero value otherwise.

### GetConfiguredOk

`func (o *ContextProviderListProvidersInner) GetConfiguredOk() (*bool, bool)`

GetConfiguredOk returns a tuple with the Configured field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConfigured

`func (o *ContextProviderListProvidersInner) SetConfigured(v bool)`

SetConfigured sets Configured field to given value.

### HasConfigured

`func (o *ContextProviderListProvidersInner) HasConfigured() bool`

HasConfigured returns a boolean if a field has been set.

### GetEnabled

`func (o *ContextProviderListProvidersInner) GetEnabled() bool`

GetEnabled returns the Enabled field if non-nil, zero value otherwise.

### GetEnabledOk

`func (o *ContextProviderListProvidersInner) GetEnabledOk() (*bool, bool)`

GetEnabledOk returns a tuple with the Enabled field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnabled

`func (o *ContextProviderListProvidersInner) SetEnabled(v bool)`

SetEnabled sets Enabled field to given value.

### HasEnabled

`func (o *ContextProviderListProvidersInner) HasEnabled() bool`

HasEnabled returns a boolean if a field has been set.

### GetRemote

`func (o *ContextProviderListProvidersInner) GetRemote() bool`

GetRemote returns the Remote field if non-nil, zero value otherwise.

### GetRemoteOk

`func (o *ContextProviderListProvidersInner) GetRemoteOk() (*bool, bool)`

GetRemoteOk returns a tuple with the Remote field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRemote

`func (o *ContextProviderListProvidersInner) SetRemote(v bool)`

SetRemote sets Remote field to given value.

### HasRemote

`func (o *ContextProviderListProvidersInner) HasRemote() bool`

HasRemote returns a boolean if a field has been set.

### GetHost

`func (o *ContextProviderListProvidersInner) GetHost() string`

GetHost returns the Host field if non-nil, zero value otherwise.

### GetHostOk

`func (o *ContextProviderListProvidersInner) GetHostOk() (*string, bool)`

GetHostOk returns a tuple with the Host field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHost

`func (o *ContextProviderListProvidersInner) SetHost(v string)`

SetHost sets Host field to given value.

### HasHost

`func (o *ContextProviderListProvidersInner) HasHost() bool`

HasHost returns a boolean if a field has been set.

### GetHasKey

`func (o *ContextProviderListProvidersInner) GetHasKey() bool`

GetHasKey returns the HasKey field if non-nil, zero value otherwise.

### GetHasKeyOk

`func (o *ContextProviderListProvidersInner) GetHasKeyOk() (*bool, bool)`

GetHasKeyOk returns a tuple with the HasKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHasKey

`func (o *ContextProviderListProvidersInner) SetHasKey(v bool)`

SetHasKey sets HasKey field to given value.

### HasHasKey

`func (o *ContextProviderListProvidersInner) HasHasKey() bool`

HasHasKey returns a boolean if a field has been set.

### GetHasToken

`func (o *ContextProviderListProvidersInner) GetHasToken() bool`

GetHasToken returns the HasToken field if non-nil, zero value otherwise.

### GetHasTokenOk

`func (o *ContextProviderListProvidersInner) GetHasTokenOk() (*bool, bool)`

GetHasTokenOk returns a tuple with the HasToken field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHasToken

`func (o *ContextProviderListProvidersInner) SetHasToken(v bool)`

SetHasToken sets HasToken field to given value.

### HasHasToken

`func (o *ContextProviderListProvidersInner) HasHasToken() bool`

HasHasToken returns a boolean if a field has been set.

### GetTrusted

`func (o *ContextProviderListProvidersInner) GetTrusted() bool`

GetTrusted returns the Trusted field if non-nil, zero value otherwise.

### GetTrustedOk

`func (o *ContextProviderListProvidersInner) GetTrustedOk() (*bool, bool)`

GetTrustedOk returns a tuple with the Trusted field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrusted

`func (o *ContextProviderListProvidersInner) SetTrusted(v bool)`

SetTrusted sets Trusted field to given value.

### HasTrusted

`func (o *ContextProviderListProvidersInner) HasTrusted() bool`

HasTrusted returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


