

# KbPolicy

What a base is read from. `tags`/`docs`: only these. `notTags`/`notDocs`: never these, whatever else allows them. A request's own filters narrow it further; `filters.policy: off` looks past it.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**notTags** | **List&lt;String&gt;** |  |  [optional] |
|**docs** | **List&lt;String&gt;** |  |  [optional] |
|**notDocs** | **List&lt;String&gt;** |  |  [optional] |
|**prefer** | [**List&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, the first step the most authoritative. |  [optional] |



