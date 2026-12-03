# DestinationSaved

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Destination** | [**Destination**](Destination.md) |  | 
**KeyDropped** | **bool** | The saved key was not kept because the address changed — ask for it again. | 

## Methods

### NewDestinationSaved

`func NewDestinationSaved(destination Destination, keyDropped bool, ) *DestinationSaved`

NewDestinationSaved instantiates a new DestinationSaved object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDestinationSavedWithDefaults

`func NewDestinationSavedWithDefaults() *DestinationSaved`

NewDestinationSavedWithDefaults instantiates a new DestinationSaved object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDestination

`func (o *DestinationSaved) GetDestination() Destination`

GetDestination returns the Destination field if non-nil, zero value otherwise.

### GetDestinationOk

`func (o *DestinationSaved) GetDestinationOk() (*Destination, bool)`

GetDestinationOk returns a tuple with the Destination field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDestination

`func (o *DestinationSaved) SetDestination(v Destination)`

SetDestination sets Destination field to given value.


### GetKeyDropped

`func (o *DestinationSaved) GetKeyDropped() bool`

GetKeyDropped returns the KeyDropped field if non-nil, zero value otherwise.

### GetKeyDroppedOk

`func (o *DestinationSaved) GetKeyDroppedOk() (*bool, bool)`

GetKeyDroppedOk returns a tuple with the KeyDropped field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKeyDropped

`func (o *DestinationSaved) SetKeyDropped(v bool)`

SetKeyDropped sets KeyDropped field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


