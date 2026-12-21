

# KbExtractRequestSteps

Absent or `false`: no record. Record in each field's `trace.steps` what every stage was given and passed on: what the search found and by which lanes, which passages the model was shown, what it proposed and why a value was refused (gateway 0.206.0+). `text` also keeps each call's `prompt` and the model's `answer`, word for word (gateway 0.210.0+).

## oneOf schemas
* [Boolean](Boolean.md)
* [String](String.md)

## Example
```java
// Import classes:
import net.chatpanel.sdk.model.KbExtractRequestSteps;
import net.chatpanel.sdk.model.Boolean;
import net.chatpanel.sdk.model.String;

public class Example {
    public static void main(String[] args) {
        KbExtractRequestSteps exampleKbExtractRequestSteps = new KbExtractRequestSteps();

        // create a new Boolean
        Boolean exampleBoolean = new Boolean();
        // set KbExtractRequestSteps to Boolean
        exampleKbExtractRequestSteps.setActualInstance(exampleBoolean);
        // to get back the Boolean set earlier
        Boolean testBoolean = (Boolean) exampleKbExtractRequestSteps.getActualInstance();

        // create a new String
        String exampleString = new String();
        // set KbExtractRequestSteps to String
        exampleKbExtractRequestSteps.setActualInstance(exampleString);
        // to get back the String set earlier
        String testString = (String) exampleKbExtractRequestSteps.getActualInstance();
    }
}
```


