# KbListRemoteInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Gateway** | Pointer to **string** |  | [optional] 
**Id** | Pointer to **string** |  | [optional] 
**Host** | Pointer to **string** |  | [optional] 
**Cards** | Pointer to [**[]KbCard**](KbCard.md) |  | [optional] 
**Error** | Pointer to **string** |  | [optional] 

## Methods

### NewKbListRemoteInner

`func NewKbListRemoteInner() *KbListRemoteInner`

NewKbListRemoteInner instantiates a new KbListRemoteInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbListRemoteInnerWithDefaults

`func NewKbListRemoteInnerWithDefaults() *KbListRemoteInner`

NewKbListRemoteInnerWithDefaults instantiates a new KbListRemoteInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetGateway

`func (o *KbListRemoteInner) GetGateway() string`

GetGateway returns the Gateway field if non-nil, zero value otherwise.

### GetGatewayOk

`func (o *KbListRemoteInner) GetGatewayOk() (*string, bool)`

GetGatewayOk returns a tuple with the Gateway field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGateway

`func (o *KbListRemoteInner) SetGateway(v string)`

SetGateway sets Gateway field to given value.

### HasGateway

`func (o *KbListRemoteInner) HasGateway() bool`

HasGateway returns a boolean if a field has been set.

### GetId

`func (o *KbListRemoteInner) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *KbListRemoteInner) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *KbListRemoteInner) SetId(v string)`

SetId sets Id field to given value.

### HasId

`func (o *KbListRemoteInner) HasId() bool`

HasId returns a boolean if a field has been set.

### GetHost

`func (o *KbListRemoteInner) GetHost() string`

GetHost returns the Host field if non-nil, zero value otherwise.

### GetHostOk

`func (o *KbListRemoteInner) GetHostOk() (*string, bool)`

GetHostOk returns a tuple with the Host field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHost

`func (o *KbListRemoteInner) SetHost(v string)`

SetHost sets Host field to given value.

### HasHost

`func (o *KbListRemoteInner) HasHost() bool`

HasHost returns a boolean if a field has been set.

### GetCards

`func (o *KbListRemoteInner) GetCards() []KbCard`

GetCards returns the Cards field if non-nil, zero value otherwise.

### GetCardsOk

`func (o *KbListRemoteInner) GetCardsOk() (*[]KbCard, bool)`

GetCardsOk returns a tuple with the Cards field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCards

`func (o *KbListRemoteInner) SetCards(v []KbCard)`

SetCards sets Cards field to given value.

### HasCards

`func (o *KbListRemoteInner) HasCards() bool`

HasCards returns a boolean if a field has been set.

### GetError

`func (o *KbListRemoteInner) GetError() string`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *KbListRemoteInner) GetErrorOk() (*string, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *KbListRemoteInner) SetError(v string)`

SetError sets Error field to given value.

### HasError

`func (o *KbListRemoteInner) HasError() bool`

HasError returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


