package listeners;

import java.awt.Component;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.Connection;
import javax.swing.JOptionPane;
import javax.swing.SwingUtilities;

import dbManipulation.DbManipulation;
import model.Model.WorkMode;
import model.table.GeneralTableModel;
import view.frame.MainView;
import view.frame.table.Table;
/**
 * Klasa za rukovanje dogadjajima klika na stavke u toolbar-u.
 * @author G1
 */
public class TableToolbarActionListener implements ActionListener {

	DbManipulation dbManipulation = DbManipulation.createConnection();			
	Connection connection = dbManipulation.getConnection();

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na stavke u toolbar-u.
	 */	
	@Override
	public void actionPerformed(ActionEvent e) {
		
		MainView mainFrame = (MainView) SwingUtilities.getWindowAncestor((Component) e.getSource());
		Table table = mainFrame.getMainPanel().getTable();
		int selectedRow = table.getSelectedRow();
		
		switch (e.getActionCommand()) {
		case "edit":
			
			mainFrame.getModel().setWorkMode(WorkMode.EDIT);
			mainFrame.getMainPanel().refreshFormPanel();
			int i =0;

			table.setRowSelectionAllowed(false);
			table.setColumnSelectionAllowed(false);
			mainFrame.getMainPanel().updateUI();			
			break;
		case "delete":
			Object primaryKey = table.getModel().getValueAt(selectedRow, 0);		
			int response = JOptionPane.showConfirmDialog(mainFrame, "Da li ste sigurni da zelite obrisati "
					+ "red?", "Potvrda brisanja", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE);
			if(response == JOptionPane.YES_OPTION)
			{
				GeneralTableModel model = (GeneralTableModel) table.getModel();
				if(model.deleteRowById(primaryKey)) {
					JOptionPane.showMessageDialog(mainFrame, "Red je uspjesno izbrisan", "Operacija uspjesna"
							, JOptionPane.INFORMATION_MESSAGE);
				}
				model.getAllData();
				table.updateUI();
			}
			break;
		case "delete1":
			Object primaryKeyy = table.getModel().getValueAt(selectedRow, 2);		
			int responsee = JOptionPane.showConfirmDialog(mainFrame, "Da li ste sigurni da zelite obrisati "
					+ "red?", "Potvrda brisanja", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE);
			if(responsee == JOptionPane.YES_OPTION)
			{
				GeneralTableModel model = (GeneralTableModel) table.getModel();
				if(model.deleteRowById(primaryKeyy)) {
					JOptionPane.showMessageDialog(mainFrame, "Red je uspjesno izbrisan", "Operacija uspjesna"
							, JOptionPane.INFORMATION_MESSAGE);
				}
				model.getAllData();
				table.updateUI();
			}
			break;
		default:
			break;
		}
	}

}
