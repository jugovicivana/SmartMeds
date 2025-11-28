package view.frame.statusbar;

import java.awt.Color;
import java.awt.Dimension;
import java.awt.Toolkit;
import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.BoxLayout;
import javax.swing.JLabel;
import javax.swing.JPanel;

/**
 * Status bar glavnog okvira aplikacije. sadrzi informacije o trenutnom stanju aplikacije, otvorenoj tabeli i selektovanom redu.
 * @author G1
 */
public class StatusBar extends JPanel {

	private static final long serialVersionUID = 1L;
	
	private JLabel selectedTable = null;
	private JLabel applicationState = null;
	private JLabel currentRow = null;

	private Toolkit toolkit = Toolkit.getDefaultToolkit();
	
	/**
	 * Konstruktor klase StatusBar inicijalizuje statusnu traku aplikacije sa tri prikazana elementa:
	 * ime selektovane tabele, trenutni status aplikacije, i trenutno selektovani red.
	 */
	public StatusBar() {

		setPreferredSize(new Dimension(toolkit.getScreenSize().width, 25));
		setLayout(new BoxLayout(this, BoxLayout.X_AXIS));
		setBorder(BorderFactory.createMatteBorder(1, 0, 0, 0, new Color(26,77,46)));
		
		selectedTable = new JLabel("");
		applicationState = new JLabel("");
		currentRow = new JLabel("");
		selectedTable.setForeground(new Color(180,227,128));
		applicationState.setForeground(new Color(180,227,128));
		currentRow.setForeground(new Color(180,227,128));
		
		setBackground(new Color(26,77,46));
		add(Box.createHorizontalStrut(5));
		add(selectedTable);
		add(Box.createHorizontalGlue());
		add(applicationState);
		add(Box.createHorizontalGlue());
		add(currentRow);
		add(Box.createHorizontalStrut(10));
	}
	
	public void setState(String state) {
		applicationState.setText(state);
	}
	public String getState() {
		return applicationState.getText();
	}
	public void setTable(String table) {
		selectedTable.setText(table);
	}
	
	/**
	 * Dodavanje podataka o selektovanom redu.
	 * @param row red koji je selektovan
	 * @param rowCount ukupni broj redova prikazane tabele
	 */
	public void setCurrentRow(int row, int rowCount) {
		if(row >= 0) {
			currentRow.setText("Selektovan red: " + String.valueOf(row + 1) + " od " + String.valueOf(rowCount));			
		}
		else {
			currentRow.setText("");
		}
	}
	
}
