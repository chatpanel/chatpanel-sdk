

# RetrievalSearchTavilyRequestIncludeRawContent

## oneOf schemas
* [Boolean](Boolean.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.RetrievalSearchTavilyRequestIncludeRawContent;
import net.chatpanel.sdk.model.Boolean;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        RetrievalSearchTavilyRequestIncludeRawContent exampleRetrievalSearchTavilyRequestIncludeRawContent = new RetrievalSearchTavilyRequestIncludeRawContent();

        // create a new Boolean
        Boolean exampleBoolean = new Boolean();
        // set RetrievalSearchTavilyRequestIncludeRawContent to Boolean
        exampleRetrievalSearchTavilyRequestIncludeRawContent.setActualInstance(exampleBoolean);
        // to get back the Boolean set earlier
        Boolean testBoolean = (Boolean) exampleRetrievalSearchTavilyRequestIncludeRawContent.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set RetrievalSearchTavilyRequestIncludeRawContent to String
        exampleRetrievalSearchTavilyRequestIncludeRawContent.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleRetrievalSearchTavilyRequestIncludeRawContent.getActualInstance();
    }
}
```


