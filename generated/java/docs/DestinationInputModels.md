

# DestinationInputModels

## oneOf schemas
* [List<String>](List<String>.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.DestinationInputModels;
import net.chatpanel.sdk.model.List<String>;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        DestinationInputModels exampleDestinationInputModels = new DestinationInputModels();

        // create a new List<String>
        List<String> exampleList<String> = new List<String>();
        // set DestinationInputModels to List<String>
        exampleDestinationInputModels.setActualInstance(exampleList<String>);
        // to get back the List<String> set earlier
        List<String> testList<String> = (List<String>) exampleDestinationInputModels.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set DestinationInputModels to String
        exampleDestinationInputModels.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleDestinationInputModels.getActualInstance();
    }
}
```


