

# KbChangesRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  |  [optional] |
|**docs** | **List&lt;String&gt;** | Only these documents, whenever they were added. |  [optional] |
|**limit** | **Integer** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. |  [optional] |
|**schema** | **Map&lt;String, Object&gt;** | The schema as it is now. |  [optional] |
|**fields** | [**List&lt;KbExtractField&gt;**](KbExtractField.md) |  |  [optional] |
|**before** | [**KbRun**](KbRun.md) |  |  [optional] |
|**answers** | [**List&lt;KbExtractResult&gt;**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. |  [optional] |



