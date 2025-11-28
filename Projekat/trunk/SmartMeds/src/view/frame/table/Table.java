package view.frame.table;

import java.awt.Cursor;
import java.awt.Font;

import javax.swing.JLabel;
import javax.swing.JTable;
import javax.swing.ListSelectionModel;
import javax.swing.SwingConstants;
import javax.swing.event.ListSelectionListener;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.JTableHeader;
import javax.swing.table.TableCellRenderer;
import javax.swing.table.TableColumn;
import javax.swing.table.TableColumnModel;

import java.awt.Color;
import java.awt.Component;
import model.table.CustomTableModel;
import model.table.GeneralTableModel;
import view.frame.table.cellrenderer.CustomTableCellRenderer;

/**
 * Klasa Table predstavlja prilagođenu tabelu koja nasleđuje JTable. 
 * Koristi prilagođene rendere za prikaz podataka i zaglavlja tabele.
 * Podešava razlicite opcije za prikaz i ponašanje tabele, ukljucujući visinu redova, nacin selekcije, 
 * boje pozadine i druge karakteristike prikaza.
 * @author G1
 */
public class Table extends JTable {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private CustomTableModel tableModel;
	
	 /**
     * Konstruktor klase Table. 
     * Inicijalizuje tabelu sa zadatim modelom podataka i podešava osnovne karakteristike prikaza tabele.
     *
     * @param tableModel Instanca CustomTableModel-a koja sadrži podatke za prikaz u tabeli.
     */
	public Table(CustomTableModel tableModel) {
		this.tableModel = tableModel;
		
		setRowHeight(30);
		setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
		getTableHeader().setReorderingAllowed(false);
		setAutoResizeMode(JTable.AUTO_RESIZE_ALL_COLUMNS);
		
		setDefaultRenderer(Object.class, new CustomTableCellRenderer());
		setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));
		
        JTableHeader header = getTableHeader();
        header.setDefaultRenderer(new CustomHeaderRenderer());
        
        setBackground(Color.red); 
	}
	
	public CustomTableModel getTableModel() {
		return tableModel;
	}
	public void setSelectionListener(ListSelectionListener listener) {
		getSelectionModel().addListSelectionListener(listener);
	}
	public void setTableModel(GeneralTableModel tableModel) {
		
	    setModel(tableModel);
	    if (tableModel.getColumns() != null) {
	        TableColumnModel columnModel = getColumnModel();
	        
	      
            
	        for (int i = 0; i < columnModel.getColumnCount(); i++) {
	            TableColumn tableColumn = columnModel.getColumn(i);
	            int preferredWidth = tableColumn.getMinWidth();
	            int maxWidth = tableColumn.getMaxWidth(); 


	            for (int row = 0; row < getRowCount(); row++) {
	                TableCellRenderer cellRenderer = getCellRenderer(row, i);
	                Component comp = prepareRenderer(cellRenderer, row, i);

	                String cellText = ((JLabel) comp).getText().trim();
	                comp = new JLabel(cellText);
	                int width = comp.getPreferredSize().width + getIntercellSpacing().width;
	                preferredWidth = Math.max(preferredWidth, width);

	                if (preferredWidth >= maxWidth) {
	                    preferredWidth = maxWidth;
	                    break;
	                }
	            }
	            tableColumn.setPreferredWidth(preferredWidth);
	        }
	    }
	}


	public void setTableModel() {
		setModel(tableModel);
	}
}
class CustomHeaderRenderer extends DefaultTableCellRenderer {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
    public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column) {
        JLabel headerLabel = (JLabel) super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
        headerLabel.setHorizontalAlignment(JLabel.CENTER);
        headerLabel.setBackground(new Color(17,66,50));
        headerLabel.setForeground(Color.WHITE);
        headerLabel.setFont(new Font("Serif", Font.BOLD, 16));
        return headerLabel;
    }
}
