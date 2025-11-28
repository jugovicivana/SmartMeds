package view.frame.form;

import java.awt.BorderLayout;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTextField;

import model.table.columns.TableColumnModel;

/**
 * Klasa InputComponent je prilagođena komponenta koja sadrži labelu i tekstualno polje 
 * za unos podataka. Koristi se za prikaz i unos vrijednosti za određenu kolonu iz modela tabele.
 * @author G1
 */
public class InputComponent extends JPanel {

	private static final long serialVersionUID = 1L;
	private JLabel label = null;
	private JTextField textField = null;
	private TableColumnModel tableColumnModel = null;
	
	
	/**
	 * Konstruktor za inicijalizovanje klase.
	 * @param tableColumnModel Model kolone tabele koji sadrži informacije o koloni za koju je ovaj unos povezan.
	 */
	public InputComponent(TableColumnModel tableColumnModel) {
		this.tableColumnModel = tableColumnModel;
		
		setLayout(new BorderLayout());
		
		label = new JLabel(tableColumnModel.getColumnName());
		add(label, BorderLayout.NORTH);
		textField = new JTextField(20);
		add(textField, BorderLayout.SOUTH);	
		
	}

	public TableColumnModel getTableColumnModel() {
		return tableColumnModel;
	}
	
	public void setValue(String value) {
		this.textField.setText(value);
	}
	public String getValue() {
		return this.textField.getText();
	}
	public void resetField() {
		textField.setText("");
	}
	
	public void setEnabled(boolean enabled) {
		textField.setEnabled(enabled);
	}
}
