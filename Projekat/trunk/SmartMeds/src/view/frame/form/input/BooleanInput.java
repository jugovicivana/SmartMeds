package view.frame.form.input;

import java.awt.Color;
import java.awt.Component;
import java.awt.Font;

import javax.swing.BorderFactory;
import javax.swing.ButtonGroup;
import javax.swing.JPanel;
import javax.swing.JRadioButton;
import javax.swing.SwingUtilities;
import javax.swing.border.LineBorder;
import javax.swing.border.TitledBorder;

import model.tree.TreeElement.Column;


/**
 * JPanel koji sadrzi radio buttone za inpute tipa boolean.
 * @author G1

 */
public class BooleanInput extends JPanel implements InputField{

	private static final long serialVersionUID = 1L;
	
	private JRadioButton btnTrue = new JRadioButton("Da");
	private final JRadioButton btnFalse = new JRadioButton("Ne");
	private final ButtonGroup btnGroup = new ButtonGroup();

	private final Column column;
	private Boolean value;
	
	
	/**
	 * Konstruktor za inicijalizaciju inputa na osnovu proslijedjene kolone
	 * @param column kolona na koju se odnosi BooleanInput
	 */
	public BooleanInput(Column column) {
		this.column = column;
		
		TitledBorder border = new TitledBorder(column.getName());
		setBorder(border);
		
        LineBorder lineBorder = new LineBorder(Color.DARK_GRAY, 1); 

        TitledBorder titledBorder = BorderFactory.createTitledBorder(lineBorder, column.getName());
        titledBorder.setTitleColor(Color.DARK_GRAY);
        

        Font titleFont = new Font("Arial", Font.PLAIN, 12);

        titledBorder.setTitleFont(titleFont);
        
        setBorder(titledBorder);
        
		btnGroup.add(btnTrue);
		btnGroup.add(btnFalse);
		
		add(btnTrue);
		add(btnFalse);
		btnTrue.setBackground(new Color(26,83,25));
		btnFalse.setBackground(new Color(26,83,25));
		btnTrue.setForeground(Color.WHITE);
		btnFalse.setForeground(Color.WHITE);
		
	}

	@Override
	public Object getValue() {

		if(btnTrue.isSelected()) return true;
		return false;
	}

	@Override
	public void setValue(Object object) {		
		if(object=="Da")
			value=true;
		else if(object=="Ne")
			value=false;
		
		SwingUtilities.invokeLater(()->handleValueChanged());
	}
	
	private void handleValueChanged() {
		if(value != null) {
			if(value) {
				btnTrue.setSelected(true);
			}
			else {
				btnFalse.setSelected(true);
			}
		}
		else {
			btnGroup.clearSelection();
		}
	}

	@Override
	public void setReferenceBtn(Component btn) {

		
	}
	
	@Override
	public void setEnabled(boolean enabled) {
		btnTrue.setEnabled(enabled);
		btnFalse.setEnabled(enabled);
	}

	@Override
	public boolean isPrimary() {

		return false;
	}

	@Override
	public boolean isNullable() {

		return column.isNullable();
	}
	
	@Override
	public String getName() {
		return column.getName();
	}

	@Override
	public boolean isAutoIncrement() {

		return false;
	}
	@Override
	public void setFocused() {
		
	}

	@Override
	public void setForeground() {
		
	}

	@Override
	public boolean isForeign() {
		return false;
	}

}
