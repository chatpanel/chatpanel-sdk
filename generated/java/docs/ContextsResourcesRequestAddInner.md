

# ContextsResourcesRequestAddInner

## oneOf schemas
* [ContextRef](ContextRef.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.ContextsResourcesRequestAddInner;
import net.chatpanel.sdk.model.ContextRef;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        ContextsResourcesRequestAddInner exampleContextsResourcesRequestAddInner = new ContextsResourcesRequestAddInner();

        // create a new ContextRef
        ContextRef exampleContextRef = new ContextRef();
        // set ContextsResourcesRequestAddInner to ContextRef
        exampleContextsResourcesRequestAddInner.setActualInstance(exampleContextRef);
        // to get back the ContextRef set earlier
        ContextRef testContextRef = (ContextRef) exampleContextsResourcesRequestAddInner.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set ContextsResourcesRequestAddInner to String
        exampleContextsResourcesRequestAddInner.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleContextsResourcesRequestAddInner.getActualInstance();
    }
}
```


