package model.tree;
 
import javax.swing.tree.DefaultMutableTreeNode;
import javax.swing.tree.DefaultTreeModel;
import javax.swing.tree.TreeNode;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
 
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
 
import dbManipulation.DbManipulation;
import dbType.DatabaseType;
 
/**
* Klasa XMLTreeModel je prosirenje DefaultTreeModel-a koje koristi XML dokument za kreiranje strukture stabla.
* @author G1
*/
public class XMLTreeModel extends DefaultTreeModel {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
 
	Document document = null;
	XPathExpression xPathExpression = null;
	XPath xPath = null;
	TreeElement rootPackage;
	/**
	 * Konstruktor koji kreira model stabla na osnovu XML dokumenta i nivoa pristupa.
	 * @param root Korijen stabla.
	 * @param accessLevel Nivo pristupa korisnika.
	 * @param xml putanja do xml fajla koji će se parsirati.
	 */
	public XMLTreeModel(TreeNode root, int accessLevel, String xml) {
		super(root);
		try {
			DocumentBuilderFactory documentBuilderFactory = DocumentBuilderFactory.newDefaultInstance();
			DocumentBuilder builder = documentBuilderFactory.newDocumentBuilder();
			document = builder.parse(xml);
			XPathFactory xPathFactory = XPathFactory.newInstance();
			xPath = xPathFactory.newXPath();
			Node connection = (Node) xPath.compile("/*/connection").evaluate(document, XPathConstants.NODE);


			xPathExpression = xPath.compile("database");
			Node database = (Node)xPathExpression.evaluate(document, XPathConstants.NODE);
			rootPackage = new TreeElement.Package();
			rootPackage.code = null;
			rootPackage.name = "SmartMeds";
			xPathExpression = xPath.compile("package");
			NodeList packages = (NodeList) xPathExpression.evaluate(database, XPathConstants.NODESET);
			subPacks(packages, rootPackage, accessLevel);
		}
		catch (Exception e) {
			e.printStackTrace();
		}
	}
	/**
	 * Rekurzivna metoda za dodavanje paketa i tabela u stablo.
	 * @param packages NodeList XML elemenata koji predstavljaju pakete.
	 * @param rootPackage Roditeljski paket u koji se dodaju novi paketi.
	 * @param accessLevel Nivo pristupa korisnika.
	 * @throws XPathExpressionException Ako dođe do greške u XPath izrazu.
	 */
	private void subPacks(NodeList packages, TreeElement rootPackage, int accessLevel) throws XPathExpressionException {
	    for (int i = 0; i < packages.getLength(); i++) {
	        TreeElement tempPackage = new TreeElement.Package();
	        tempPackage.code = null;
	        tempPackage.name = packages.item(i).getAttributes().getNamedItem("name").getNodeValue();
	        Node acl = packages.item(i).getAttributes().getNamedItem("accessLevel");
	        if(acl != null) {
	        	boolean accessAllowed = acl.getNodeValue().contains(String.valueOf(accessLevel));
	        	if(accessAllowed) rootPackage.addElement(tempPackage);
	        }
	        else rootPackage.addElement(tempPackage);
 
	        XPathExpression xPathExpression = xPath.compile("package");
	        NodeList subpackages = (NodeList) xPathExpression.evaluate(packages.item(i), XPathConstants.NODESET);
 
	        subPacks(subpackages, tempPackage, accessLevel);
 
	        xPathExpression = xPath.compile("table");
	        NodeList tables = (NodeList) xPathExpression.evaluate(packages.item(i), XPathConstants.NODESET);
 
	        for (int j = 0; j < tables.getLength(); j++) {
	            TreeElement.Table tempTable = new TreeElement.Table();
	            tempPackage.addElement(tempTable);
	            tempTable.code = tables.item(j).getAttributes().getNamedItem("code").getNodeValue();
	            tempTable.name = tables.item(j).getAttributes().getNamedItem("name").getNodeValue();
	            tempTable.setAdmin(tables.item(j).getAttributes().getNamedItem("admin").getNodeValue());
	            tempTable.setCentral(tables.item(j).getAttributes().getNamedItem("central").getNodeValue());
	            tempTable.setPoslovnica(tables.item(j).getAttributes().getNamedItem("poslovnica").getNodeValue());
	            tempTable.setApotekar(tables.item(j).getAttributes().getNamedItem("apotekar").getNodeValue());
	            xPathExpression = xPath.compile("column");
	            NodeList columns = (NodeList) xPathExpression.evaluate(tables.item(j), XPathConstants.NODESET);
	            for (int k = 0; k < columns.getLength(); k++) {
	                TreeElement.Column tempColumn = new TreeElement.Column();

	                tempColumn.code = columns.item(k).getAttributes().getNamedItem("code").getNodeValue();
	                tempColumn.name = columns.item(k).getAttributes().getNamedItem("name").getNodeValue();
 
	                String nullableString = columns.item(k).getAttributes().getNamedItem("nullable").getNodeValue();
	                tempColumn.setNullable("true".equals(nullableString));
 
	                String primaryString = columns.item(k).getAttributes().getNamedItem("primary").getNodeValue();
	                tempColumn.setPrimary("true".equals(primaryString));
	                
	                String foreignString=columns.item(k).getAttributes().getNamedItem("foreign").getNodeValue();
	                tempColumn.setForeign("true".equals(foreignString));
	                
	                Node autoIncNode = columns.item(k).getAttributes().getNamedItem("ai");
	                if(autoIncNode == null) {
	                	tempColumn.setAutoIncrement(false);
	                }
	                else {
	                	tempColumn.setAutoIncrement(true);
	                }
 
	                tempTable.addElement(tempColumn);
	                xPathExpression = xPath.compile("refcolumn");
					Node refColumn = (Node) xPathExpression.evaluate(columns.item(k), XPathConstants.NODE);
					if(!(refColumn == null)) {
						tempColumn.setRefColumn(refColumn.getTextContent());
						xPathExpression = xPath.compile("reftable");
						Node refTable = (Node) xPathExpression.evaluate(columns.item(k), XPathConstants.NODE);
						tempColumn.setRefTable(refTable.getTextContent());
					}
	            }
 
	            xPathExpression = xPath.compile("references");
	            NodeList reference = (NodeList) xPathExpression.evaluate(tables.item(j), XPathConstants.NODESET);
 
	            for (int k = 0; k < reference.getLength(); k++) {
	                TreeElement.Table refColumn = new TreeElement.Table();
	                refColumn.code = reference.item(k).getAttributes().getNamedItem("refTable").getNodeValue();
 
	                tempTable.addReference(refColumn);
 
	                xPathExpression = xPath.compile("refColumn");
	                NodeList refKolone = (NodeList) xPathExpression.evaluate(reference.item(k), XPathConstants.NODESET);
	                for (int l = 0; l < refKolone.getLength(); l++) {
	                    TreeElement.Column refK = new TreeElement.Column();
	                    refK.code = refKolone.item(l).getTextContent();
	                    refColumn.addElement(refK);
	                }
	            }
 
	            xPathExpression = xPath.compile("crud/create");
	            Node create = (Node) xPathExpression.evaluate(tables.item(j), XPathConstants.NODE);
	            tempTable.setCreateSProc(create.getTextContent());
 
	            xPathExpression = xPath.compile("crud/retrieve");
	            Node retrieve = (Node) xPathExpression.evaluate(tables.item(j), XPathConstants.NODE);
	            tempTable.setRetrieveSProc(retrieve.getTextContent());
 
	            xPathExpression = xPath.compile("crud/update");
	            Node update = (Node) xPathExpression.evaluate(tables.item(j), XPathConstants.NODE);
	            tempTable.setUpdateSProc(update.getTextContent());
 
	            xPathExpression = xPath.compile("crud/delete");
	            Node delete = (Node) xPathExpression.evaluate(tables.item(j), XPathConstants.NODE);
	            tempTable.setDeleteSProc(delete.getTextContent());
	        }
	    }
	}
 
 
	@Override
	public Object getChild(Object parent, int index) {
		if(parent instanceof TreeElement.Package) {
			return ((TreeElement.Package) parent).getElementAt(index);			
		}
		else if (parent instanceof TreeElement.Table) {
			return null;
		}
		return null;
	}
	@Override
	public int getChildCount(Object parent) {
		if (parent instanceof TreeElement.Package) {
			return ((TreeElement.Package) parent).getAllElements().size();
		} else if (parent instanceof TreeElement.Table) {
			return 0;
		}
		return 0;
	}
 
	@Override
	public int getIndexOfChild(Object parent, Object child) {
		if (parent instanceof TreeElement.Package) {
			return ((TreeElement.Package) parent).getIndexOfElement((TreeElement) child);
		} else if (parent instanceof TreeElement.Table) {
			return -1;
		}
		return -1;
	}
 
	@Override
	public Object getRoot() {
		return this.rootPackage;
	}
 
	@Override
	public boolean isLeaf(Object node) {
		if (node instanceof TreeElement.Table) {
			return true;
		}
		return false;
	}
}