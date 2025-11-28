package view.frame.table.cellrenderer;

import java.awt.Color;
import java.awt.Component;
import java.awt.Font;

import javax.swing.JLabel;
import javax.swing.JTable;
import javax.swing.SwingConstants;
import javax.swing.table.DefaultTableCellRenderer;

import model.LoginModel;

/**
 * Klasa CustomTableCellRenderer prilagođava izgled ćelija tabele 
 * mijenjajući boje pozadine i teksta u zavisnosti od reda, kao i prilikom selekcije.
 * @author G1
 */
public class CustomTableCellRenderer extends DefaultTableCellRenderer {

	private static final long serialVersionUID = 1L;

	@Override
	public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus,
			int row, int column) {
	
		Component component = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);

		if(component instanceof JLabel)
		{
			JLabel label = (JLabel) component;
			Font font = label.getFont();
			
			if(row %2 ==0) {
				label.setBackground(new Color(180,227,128));
				label.setForeground(new Color(26,77,46));
			}
			else {
				label.setBackground(new Color(243,255,144));
				label.setForeground(new Color(26,77,46));
			};
			if(isSelected)
			{
				label.setBackground(new Color(80,141,78));
				label.setForeground(Color.WHITE);
				label.setFont(new Font(font.getName(), Font.BOLD | Font.HANGING_BASELINE, font.getSize()+1));
			}
		
			
			if(value instanceof Integer || value instanceof Long)
			{
				label.setHorizontalAlignment(JLabel.LEFT);
			}
			else {
				label.setHorizontalAlignment(JLabel.LEFT);
			}
			
			return label;
		}
		return component;
	}
}
