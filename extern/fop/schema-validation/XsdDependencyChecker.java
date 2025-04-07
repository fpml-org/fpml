import org.w3c.dom.*;
import javax.xml.parsers.*;
import java.io.File;
import java.util.*;
import java.nio.file.*;

public class XsdDependencyChecker {

    private static final String W3C_XSD_NS = "http://www.w3.org/2001/XMLSchema";

    public static void main(String[] args) throws Exception {
        if (args.length < 2) {
            System.out.println("Usage: java XsdDependencyChecker <mainXsdPath> <xsdFolderPath>");
            System.exit(1);
        }

        String mainXsdPath = args[0];
        String folderPath   = args[1];

        //System.out.println("DEBUG: Input mainXsdPath: " + mainXsdPath + " folderPath: " + folderPath);
        // 1. Collect all XSD files in the folder.
        File folder = new File(folderPath);
        if (!folder.isDirectory()) {
            System.out.println("Error: " + folderPath + " is not a directory.");
            System.exit(1);
        }

        // All .xsd filenames in the folder
        Set<String> allXsds = new HashSet<>();
        for (File f : folder.listFiles()) {
            if (f.isFile() && f.getName().toLowerCase().endsWith(".xsd")) {
                allXsds.add(f.getName());
                //System.out.println("DEBUG: Found xsd file in folder: " + f.getName());
            }
        }

        // 2. Parse the main XSD and collect transitive referenced schemaLocations
        Set<String> referencedXsds = getTransitiveReferences(mainXsdPath, folderPath, new HashSet<>());
		
		/*System.out.println("----");
		for (String ref : referencedXsds) {
			System.out.println("DEBUG: Referenced XSD: " + ref);
		}*/
		
        // 3. Determine which XSDs in the folder are unreferenced
        Set<String> unreferenced = new HashSet<>(allXsds);
        unreferenced.removeAll(referencedXsds);
		
        // Remove the main file if it exists in the folder.
        String mainFileName = new File(mainXsdPath).getName();
        unreferenced.remove(mainFileName);

        // 4. Print results
        if (unreferenced.isEmpty()) {
            System.out.println("All XSD files in " + folderPath + " are referenced (directly or transitively) by the main schema.");
        } else {
            System.out.println("These XSD files are NOT referenced by the main schema:");
            for (String filename : unreferenced) {
                System.out.println("ERROR: Unused file: " + filename);
            }
        }
    }

    /**
     * Recursively collects schemaLocation references from the given XSD file.
     * It processes xsd:import, xsd:include, and xsd:redefine elements,
     * and if the referenced file exists in the given folder, it will also
     * collect its references.
     */
    private static Set<String> getTransitiveReferences(String xsdPath, String folderPath, Set<String> visited) throws Exception {
        // Avoid processing a file more than once.
        if (visited.contains(xsdPath)) {
            return new HashSet<>();
        }
        visited.add(xsdPath);

        // Get immediate references from the current file.
        Set<String> locations = parseXsdReferences(xsdPath);
        Set<String> transitiveRefs = new HashSet<>(locations);

        // For each immediate reference, if the file exists in the folder,
        // recursively collect its references.
        for (String ref : locations) {
            File referencedFile = new File(folderPath, ref);
            if (referencedFile.exists() && referencedFile.isFile()) {
                transitiveRefs.addAll(getTransitiveReferences(referencedFile.getAbsolutePath(), folderPath, visited));
            }
        }
        return transitiveRefs;
    }

    /**
     * Parse the given XSD file and extract all schemaLocations from
     * xsd:import, xsd:include, and xsd:redefine elements.
     */
    private static Set<String> parseXsdReferences(String xsdPath) throws Exception {
        Set<String> locations = new HashSet<>();

        // Build a DOM
        DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
        dbf.setNamespaceAware(true);
        DocumentBuilder builder = dbf.newDocumentBuilder();
        Document doc = builder.parse(new File(xsdPath));

        // Get all elements that might have schemaLocation
        NodeList list = doc.getElementsByTagNameNS(W3C_XSD_NS, "*");
        for (int i = 0; i < list.getLength(); i++) {
            Element elem = (Element) list.item(i);
            String localName = elem.getLocalName();
            if ("import".equals(localName) || "include".equals(localName) || "redefine".equals(localName)) {
                String loc = elem.getAttribute("schemaLocation");
                if (loc != null && !loc.trim().isEmpty()) {
                    // Extract the filename in case a relative or full path is given.
                    String fileName = Paths.get(loc).getFileName().toString();
                    locations.add(fileName);
                }
            }
        }
        return locations;
    }
}
