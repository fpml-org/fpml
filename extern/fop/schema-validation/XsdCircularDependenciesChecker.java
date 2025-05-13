import java.io.File;
import java.util.*;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Element;

public class XsdCircularDependenciesChecker {
    // Dependency graph: key is the canonical path of the XSD file, value is a list of its dependencies.
    private Map<String, List<String>> dependencyGraph = new HashMap<>();

    // Recursively add a file and its dependencies.
    public void addFile(String filePath) {
        try {
            File file = new File(filePath);
            String canonicalPath = file.getCanonicalPath();
            if (dependencyGraph.containsKey(canonicalPath)) {
                return; // Already processed.
            }
            List<String> dependencies = parseDependencies(file);
            dependencyGraph.put(canonicalPath, dependencies);
            // Recursively process each dependency.
            for (String dep : dependencies) {
                addFile(dep);
            }
        } catch (Exception e) {
            System.out.println("Error processing file " + filePath + ": " + e.getMessage());
        }
    }

    // Parse an XSD file to extract dependencies from both <include> and <import> elements,
    // regardless of the prefix, as long as they use the XML Schema namespace.
    private List<String> parseDependencies(File file) {
        List<String> dependencies = new ArrayList<>();
        try {
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            dbf.setNamespaceAware(true);
            DocumentBuilder db = dbf.newDocumentBuilder();
            Document doc = db.parse(file);

            // XML Schema namespace URI.
            String schemaNS = "http://www.w3.org/2001/XMLSchema";

            // Process all <include> elements.
            NodeList includeNodes = doc.getElementsByTagNameNS(schemaNS, "include");
            for (int i = 0; i < includeNodes.getLength(); i++) {
                Element includeElement = (Element) includeNodes.item(i);
                String schemaLocation = includeElement.getAttribute("schemaLocation");
                if (!schemaLocation.isEmpty()) {
                    File depFile = new File(file.getParent(), schemaLocation);
                    String canonicalDep = depFile.getCanonicalPath();
                    dependencies.add(canonicalDep);
                }
            }

            // Process all <import> elements.
            NodeList importNodes = doc.getElementsByTagNameNS(schemaNS, "import");
            for (int i = 0; i < importNodes.getLength(); i++) {
                Element importElement = (Element) importNodes.item(i);
                String schemaLocation = importElement.getAttribute("schemaLocation");
                if (!schemaLocation.isEmpty()) {
                    File depFile = new File(file.getParent(), schemaLocation);
                    String canonicalDep = depFile.getCanonicalPath();
                    dependencies.add(canonicalDep);
                }
            }
        } catch(Exception e) {
            System.out.println("Error parsing " + file.getName() + ": " + e.getMessage());
        }
        return dependencies;
    }

    // DFS-based cycle detection that records the path.
	private boolean detectCycle(String node, Set<String> visited, Set<String> recursionStack, List<String> path) {
		if (recursionStack.contains(node)) {
			// Cycle detected. Extract the cycle path.
			int cycleStartIndex = path.indexOf(node);
			List<String> cycle = new ArrayList<>(path.subList(cycleStartIndex, path.size()));
			cycle.add(node); // To show the cycle closing back on itself.
			System.out.println("Circular dependency detected:");
			for (String s : cycle) {
				System.out.println("ERROR: " + s);
			}
			return true;
		}
		if (visited.contains(node)) {
			return false;
		}
		visited.add(node);
		recursionStack.add(node);
		path.add(node);

		List<String> children = dependencyGraph.get(node);
		if (children != null) {
			for (String child : children) {
				// Only check files that are part of the graph.
				if (dependencyGraph.containsKey(child)) {
					if (detectCycle(child, visited, recursionStack, path)) {
						return true;
					}
				}
			}
		}
		recursionStack.remove(node);
		path.remove(path.size() - 1); // Backtrack.
		return false;
	}

	// Updated method that calls the modified DFS.
	public boolean hasCircularDependency() {
		Set<String> visited = new HashSet<>();
		Set<String> recursionStack = new HashSet<>();

		// For each starting node, use a new path list.
		for (String node : dependencyGraph.keySet()) {
			if (detectCycle(node, visited, recursionStack, new ArrayList<>())) {
				return true;
			}
		}
		return false;
	}


    // Main method: Pass only the main XSD file as argument.
    public static void main(String[] args) {
        if (args.length != 1) {
            System.out.println("Usage: java XsdCircularDependenciesChecker <main_xsd_file>");
            return;
        }
        XsdCircularDependenciesChecker checker = new XsdCircularDependenciesChecker();
        checker.addFile(args[0]);

        if (checker.hasCircularDependency()) {
            //System.out.println("Circular dependency detected!");
        } else {
            System.out.println("No circular dependencies found.");
        }
    }
}
