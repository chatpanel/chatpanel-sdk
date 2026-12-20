# ChatPanel::KbStanding

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | Only &#x60;in_force&#x60; is read by a search that asks for nothing else. |  |
| **from** | **Date** |  | [optional] |
| **to** | **Date** | The first day it no longer holds. | [optional] |
| **dated** | **Boolean** | False: nobody stated its first day. It is read, and it is not proof. |  |
| **basis** | **String** |  | [optional] |
| **by** | **String** | The document that replaced it. | [optional] |
| **why** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbStanding.new(
  state: null,
  from: null,
  to: null,
  dated: null,
  basis: null,
  by: null,
  why: null
)
```

