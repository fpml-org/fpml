import java.io.File;
import java.util.ArrayList;
import java.util.List;
import javax.xml.XMLConstants;
import javax.xml.validation.Schema;
import javax.xml.validation.SchemaFactory;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;

public class IndividualXSDValidator {
    public static void main(String[] args) {
        if (args.length == 0) {
            System.out.println("Usage: java IndividualXSDValidator <path-to-xsd>");
            System.exit(1);
        }

        for (String xsdPath : args) {
            File xsdFile = new File(xsdPath);
            if (!xsdFile.exists()) {
                System.out.println("ERROR: File not found - " + xsdPath);
                continue;
            }

            System.out.println("Validating: " + xsdPath);
            boolean isValid = validateXSD(xsdFile);
            
            // if (isValid) {
            //     System.out.println("SUCCESS: " + xsdPath + " is valid.");
            // } else {
            //     System.out.println("ERROR: Validation failed for " + xsdPath);
            // }
        }
    }

    public static boolean validateXSD(File xsdFile) {
        try {
            SchemaFactory factory = SchemaFactory.newInstance(XMLConstants.W3C_XML_SCHEMA_NS_URI);

            // Set up a custom error handler to collect all errors.
            CollectingErrorHandler errorHandler = new CollectingErrorHandler();
            factory.setErrorHandler(errorHandler);

            // Compile the schema.
            Schema schema = factory.newSchema(xsdFile);

            // Retrieve and print all collected errors with line/column numbers.
            List<SAXParseException> errors = errorHandler.getErrors();
            if (!errors.isEmpty()) {
                // Print the filename once since errors were found
                //System.out.println("Errors found in: " + xsdFile.getPath());
                for (SAXParseException e : errors) {
                    int lineNumber = e.getLineNumber();
                    int columnNumber = e.getColumnNumber(); // Might be -1 if not available
                    
					String location = "[Line: " + lineNumber + (columnNumber != -1 ? ", Column: " + columnNumber : "") + "]";
                    System.out.println("ERROR: " + location + " " + e.getMessage());
                }
                return false; // Indicate validation failed because errors were collected
            } else {
                return true; // Indicate validation succeeded
            }
        } catch (SAXException e) {
            // Catch exceptions thrown directly by newSchema(), often the first fatal error
            // SAXParseException is a subclass of SAXException, so it might contain location info too
            int lineNumber = -1;
            int columnNumber = -1;
            if (e instanceof SAXParseException) {
                SAXParseException spe = (SAXParseException) e;
                lineNumber = spe.getLineNumber();
                columnNumber = spe.getColumnNumber();
            }

            // Format the output for exceptions caught directly
            String location = (lineNumber != -1 ? "[Line: " + lineNumber + (columnNumber != -1 ? ", Column: " + columnNumber : "") + "] " : "");

            System.out.println("ERROR: " + location + e.getMessage());
            return false; // Indicate validation failed due to exception
        }
        
    }
}

// Custom ErrorHandler to collect all errors
class CollectingErrorHandler implements ErrorHandler {
    private List<SAXParseException> errors = new ArrayList<>();

    @Override
    public void warning(SAXParseException exception) throws SAXException {
        errors.add(exception);
    }

    @Override
    public void error(SAXParseException exception) throws SAXException {
        errors.add(exception);
    }

    @Override
    public void fatalError(SAXParseException exception) throws SAXException {
        errors.add(exception);
    }

    public List<SAXParseException> getErrors() {
        return errors;
    }
}