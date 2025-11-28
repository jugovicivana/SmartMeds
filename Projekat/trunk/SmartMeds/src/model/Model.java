package model;

import javax.swing.tree.DefaultMutableTreeNode;

import model.table.GeneralTableModel;
import model.tree.XMLTreeModel;

/**
 * Klasa Model cuva informacije o trenutnom režimu rada, modelima tabele i stabla,
 * kao i korisnickom ID-u i nivou pristupa. 
 * @author G1
*/
public class Model {

	public enum WorkMode{
		ADD,
		EDIT
	}
	
	private WorkMode workMode = WorkMode.ADD;
	private GeneralTableModel tableModel = null;
	private XMLTreeModel treeModel = null;
	private String userId;
	private int accessLevel;
	
	public WorkMode getWorkMode() {
		return workMode;
	}
	public void setWorkMode(WorkMode workMode) {
		this.workMode = workMode;
	}
	
	
	public GeneralTableModel getTableModel() {
		return tableModel;
	}
	
	public void setTableModel(GeneralTableModel tableModel) {
		this.tableModel = tableModel;
	}
	
	
	public XMLTreeModel getTreeModel() {
		return treeModel;
	}
	public void setTreeModel(XMLTreeModel treeModel) {
		this.treeModel = treeModel;
	}
	
	/**
	 * Konstruktor klase inicijalizuje klasu Model sa korisnickim ID-om, nivoom pristupa i XML podacima.
	 * @param userId Identifikator korisnika.
	 * @param accessLevel Nivo pristupa korisnika.
	 * @param xml Putanja do xml fajla koji se koristi.
	 */	
	public Model(String userId, int accessLevel, String xml) {
		this.userId=userId;
		this.accessLevel=accessLevel;
		setTreeModel(new XMLTreeModel(new DefaultMutableTreeNode(), accessLevel, xml));
	}
	
	public String getUserId() {
		return userId;
	}
	public int getAccessLevel() {
		return accessLevel;
	}
		
}
