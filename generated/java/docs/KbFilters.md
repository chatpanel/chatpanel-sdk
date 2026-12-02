

# KbFilters

Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**pages** | **List&lt;Integer&gt;** |  |  [optional] |
|**label** | **String** |  |  [optional] |
|**section** | **String** |  |  [optional] |
|**form** | [**FormEnum**](#FormEnum) |  |  [optional] |
|**types** | **List&lt;String&gt;** |  |  [optional] |
|**docs** | **List&lt;String&gt;** |  |  [optional] |



## Enum: FormEnum

| Name | Value |
|---- | -----|
| PROSE | &quot;prose&quot; |
| LIST | &quot;list&quot; |
| TABLE | &quot;table&quot; |



