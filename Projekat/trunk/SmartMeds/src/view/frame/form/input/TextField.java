package view.frame.form.input;
 
import java.awt.Color;
 
import java.awt.Component;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.Insets;
 
import javax.swing.BorderFactory;
import javax.swing.JFormattedTextField;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.event.DocumentEvent;
import javax.swing.event.DocumentListener;

import model.LoginModel;
import model.tree.TreeElement.Column;
 
/**
* TextField je JPanel koji implementira InputField i sadrži formatirano tekstualno polje.
* @author G1
* 
*/
public class TextField extends JPanel implements InputField {

	private static final long serialVersionUID = 1L;
	private Column column;
	private JFormattedTextField formattedField;
	private Component referenceBtn;
	private String name;

	/**
	 * Konstruktor koji kreira TextField sa zadatim labelom, formatiranim tekstualnim poljem i kolonom.
	 * @param label Tekst labele.
	 * @param formattedTextField Formatirano tekstualno polje.
	 * @param column Kolona koja se koristi za definisanje polja.
	 */
	public TextField(String label, JFormattedTextField formattedTextField, Column column) {
		this.formattedField = formattedTextField;
		this.column = column;
		this.formattedField.setEnabled(!column.isPrimary() || !column.isForeign());
		this.name = column.getName();
 
		this.formattedField.setPreferredSize(new Dimension(200, 20));

 
		if(column.getRefTable() != null) {
			setEnabled(false);
		}

		if(this.name.equals("Oznaka drzave")) {
			this.formattedField.setValue("BIH");
			}
		else if(this.name.equals("Poslovni sistem")) {
			this.formattedField.setValue("SmartMeds");
			}
		if(LoginModel.accessLevel==4 && this.getName().equals("Poslovni saradnik"))
			this.setName("Poslovni saradnik*");
		
		this.formattedField.getDocument().addDocumentListener(new ChangeListener());
		JLabel labela = new JLabel(label);
		labela.setLabelFor(this.formattedField);
		labela.setFont(new Font("Segoe UI", Font.PLAIN, 15));
		formattedTextField.setFont(new Font("Segoe UI", Font.PLAIN, 15));
		setForeground(Color.DARK_GRAY);
		formattedTextField.setBackground(new Color(26,83,25));
		formattedTextField.setForeground(Color.WHITE);
		
		setLayout(new GridBagLayout());
		GridBagConstraints gbc = new GridBagConstraints();
		gbc.gridx = 0;
		gbc.gridy = 0;
		gbc.anchor = GridBagConstraints.NORTHWEST;
		add(labela, gbc);
		gbc.gridx = 0;
		gbc.gridy = 1;
		gbc.fill = GridBagConstraints.HORIZONTAL;
		add(this.formattedField, gbc);
		setVisible(true);
	}

	public JFormattedTextField getFormattedField() {
		return formattedField;
	}
	
	public void formatForeground() {
		formattedField.setForeground(Color.DARK_GRAY);
		}

	@Override
	public Object getValue() {
 
		return formattedField.getValue();
	}
	@Override
	public void setValue(Object object) {
 
		formattedField.setValue(object);	
	}
 
	@Override
	public void setReferenceBtn(Component btn) {
 
		GridBagConstraints gbc = new GridBagConstraints();
		gbc.gridx = 1;
		gbc.gridy = 1;
		gbc.anchor = GridBagConstraints.CENTER;
		gbc.insets = new Insets(0, 4, 0, 0);
		btn.setFont(new Font("Segoe UI", Font.BOLD, 15));
		this.referenceBtn = btn;
		add(btn, gbc);
	}
	@Override
	public void setEnabled(boolean enabled) {
		if(referenceBtn == null) {
			formattedField.setEnabled(enabled);
			formattedField.setText(formattedField.getText().trim());
		}
		else {
//			formattedField.setForeground(Color.BLUE); 	
			}
	}
 
	@Override
	public boolean isPrimary() {
 
		return column.isPrimary();
	}
 
	@Override
	public boolean isNullable() {
 
		return column.isNullable();
	}
	private class ChangeListener implements DocumentListener{
 
		@Override
		public void insertUpdate(DocumentEvent e) {
 
			checkIfValid();
		}
 
		@Override
		public void removeUpdate(DocumentEvent e) {
 
			checkIfValid();
		}
 
		@Override
		public void changedUpdate(DocumentEvent e) {
 
			checkIfValid();
		}
		private void checkIfValid() {
			boolean isValid = formattedField.isEditValid();
			if(isValid) {
				formattedField.setBorder(null);
			}
			else {
			    formattedField.setBorder(BorderFactory.createLineBorder(Color.RED));
			}
		}
	}
 
	@Override
	public boolean isAutoIncrement() {
 
		return column.getAutoIncrement();
	}
	@Override
	public String getName() {
		return this.name;
	}
 
	@Override
	public void setFocused() {
		this.formattedField.requestFocusInWindow();
	}

	@Override
	public void setForeground() {
		// TODO Auto-generated method stub
	}

	@Override
	public boolean isForeign() {
		// TODO Auto-generated method stub
		return column.isForeign();
	}
}