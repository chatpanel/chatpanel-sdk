

# KbExtractResultTrace

What was searched, read and spent; `lost` says where a field with no value was lost (search, read, gate).

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**queries** | **List&lt;String&gt;** |  |  [optional] |
|**read** | **List&lt;String&gt;** |  |  [optional] |
|**rounds** | **Integer** |  |  [optional] |
|**seeks** | **List&lt;Map&lt;String, Object&gt;&gt;** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. |  [optional] |
|**follows** | **List&lt;Map&lt;String, Object&gt;&gt;** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. |  [optional] |
|**calls** | **Integer** |  |  [optional] |
|**searchMs** | **BigDecimal** |  |  [optional] |
|**modelMs** | **BigDecimal** |  |  [optional] |
|**lost** | **String** |  |  [optional] |



