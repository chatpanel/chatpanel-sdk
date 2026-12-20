

# KbExtractRequestCasesInner

## oneOf schemas
* [KbExtractCase](KbExtractCase.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbExtractRequestCasesInner;
import net.chatpanel.sdk.model.KbExtractCase;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        KbExtractRequestCasesInner exampleKbExtractRequestCasesInner = new KbExtractRequestCasesInner();

        // create a new KbExtractCase
        KbExtractCase exampleKbExtractCase = new KbExtractCase();
        // set KbExtractRequestCasesInner to KbExtractCase
        exampleKbExtractRequestCasesInner.setActualInstance(exampleKbExtractCase);
        // to get back the KbExtractCase set earlier
        KbExtractCase testKbExtractCase = (KbExtractCase) exampleKbExtractRequestCasesInner.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set KbExtractRequestCasesInner to String
        exampleKbExtractRequestCasesInner.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleKbExtractRequestCasesInner.getActualInstance();
    }
}
```


