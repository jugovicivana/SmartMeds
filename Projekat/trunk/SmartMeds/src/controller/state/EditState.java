package controller.state;

import java.util.ArrayList;
import java.util.List;

import javax.swing.JOptionPane;

import model.table.CustomTableModel;
import model.table.GeneralTableModel;
import model.tree.TreeElement.Column;
import view.frame.MainView;
import view.frame.menubar.items.EditMenu;
import view.frame.toolbar.categories.ConfirmToolbar;
import view.frame.toolbar.categories.NavigationToolbar;
import view.frame.toolbar.categories.ReportToolbar;
import view.frame.toolbar.categories.StateToolbar;

/**
 * Stanje izmjene u aplikaciji.
 * Predstavlja stanje kada je pokrenuta forma za izmjenu postojeceg reda u bazi.
 * @author G1
 */
public class EditState extends MainState {
	
	/**
	 * Konstruktor koji inicijalizuje instancu EditState sa zadatim kontekstom, te dodjeljuje dostupnost dugmadi u zavisnosti
	 * od pristupa korisnika
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 */
	public EditState(MainView appContext) {
		super(appContext);

		statusbar.setState("Uređivanje");
		statusbar.setCurrentRow(table.getSelectedRow(), table.getRowCount());
		
		EditMenu editMenu = menubar.getEditMenu();
		ConfirmToolbar confirmToolbar = toolbar.getConfirmToolbar();
		NavigationToolbar navToolbar = toolbar.getNavToolbar();
		StateToolbar stateToolbar = toolbar.getStateToolbar();
		ReportToolbar reportToolbar=toolbar.getReportToolbar();

		editMenu.getItemAccept().setEnabled(true);
		editMenu.getItemCancel().setEnabled(true);
		confirmToolbar.getBtnAccept().setEnabled(true);
		confirmToolbar.getBtnCancel().setEnabled(true);
		
		
		
		
		editMenu.getItemFirst().setEnabled(false);
		editMenu.getItemLast().setEnabled(false);
		editMenu.getItemPrev().setEnabled(false);
		editMenu.getItemNext().setEnabled(false);
		navToolbar.getBtnFirst().setEnabled(false);
		navToolbar.getBtnLast().setEnabled(false);
		navToolbar.getBtnNext().setEnabled(false);
		navToolbar.getBtnPrev().setEnabled(false);
		
	
		
		editMenu.getItemReport().setEnabled(false);
		reportToolbar.getBtnReport().setEnabled(false);
		
		
		editMenu.getItemEdit().setEnabled(false);
		editMenu.getItemNew().setEnabled(false);
		editMenu.getItemDelete().setEnabled(false);
		stateToolbar.getBtnEdit().setEnabled(false);
		stateToolbar.getBtnNew().setEnabled(false);
		stateToolbar.getBtnDelete().setEnabled(false);
		
		this.toolbar.getIdleButton().setEnabled(false);

		
		
	}

	@Override
	protected void handleSpecificSelection() {

			handleChange();
			form.disableInputs();
			form.revalidate();
			statusbar.setCurrentRow(table.getSelectedRow(), table.getRowCount());
	}
	
	@Override
	public void handleCreate() {

		form.clearAll();
		form.enableInputs();
		table.getSelectionModel().clearSelection();
		form.disableAIInputs();
		form.disableForeignInputs();
		form.setVisible(true);
		form.disablePoPotrebiCreation();
		appContext.setAppState(new CreationState(appContext));
	}

	@Override
	protected void handleSpecificSubmit() {

		String success = "false";
		CustomTableModel tblModel = (CustomTableModel)table.getModel();
		success = tblModel.editRow(form.getValues());
		int row = table.getSelectedRow();
		if(success.equals("true")) {
			JOptionPane.showMessageDialog(null, "Uspjesna izmjena reda.");
			tblModel.getAllData();
			tblModel.fireTableDataChanged();
			table.setRowSelectionInterval(row, row);
			table.revalidate();
		}
		else if(success.equals("false")){
			JOptionPane.showMessageDialog(null, "Greska prilikom izmjene reda.");

		}
		
	}
	
	@Override
	public void handleChange() {
		int row = table.getSelectedRow();
		int cols = table.getColumnCount();
		if(row >= 0) {
			List<Object> rowData = new ArrayList<>();
			for(int i=0; i<cols; i++) {
				rowData.add(table.getValueAt(row, i));
			}
			form.clearAll();
			form.fillInputs(rowData);
			form.enableInputs();
			form.disablePrimaryInputs();
			form.disableForeignInputs();
			form.disablePoPotrebi();
			form.setVisible(true);
			
		}
	}
	
	@Override
	public void handleDelete() {
		GeneralTableModel tblModel = (GeneralTableModel) table.getModel();
		
		for(int i=1; i<tblModel.getColumnCount(); i++) {
			Column col = tblModel.getColumn(i);
			if(col.isPrimary()) {
				Object key = tblModel.getValueAt(table.getSelectedRow(), i);

				
				int result = JOptionPane.showConfirmDialog(appContext, "Da li zelite da obrisete selektovani red?", "Uklanjanje reda", JOptionPane.YES_NO_OPTION, JOptionPane.QUESTION_MESSAGE);
				
				if(result == 0) {
					boolean success = tblModel.deleteRowById(key);
					if(success) {
						form.clearAll();
						tblModel.getAllData();
						table.revalidate();
						JOptionPane.showMessageDialog(appContext, "Red uspjesno obrisan");
					}
					else {
						JOptionPane.showMessageDialog(appContext, "Brisanje neuspjesno.");

					}
				}
			}
		}
	}
	
	@Override
	public void handleCancel() {
		form.clearAll();
		appContext.getMainTable().getSelectionModel().clearSelection();
		form.setVisible(false);
		
		appContext.setAppState(new ActiveState(appContext,  appContext.getMainPanel().getTableName()));
	}

	@Override
	public void handleNext() {
		int row = table.getSelectedRow();
		row++;
		if(row >= table.getRowCount()) {
			row = 0;
		}
		table.setRowSelectionInterval(row, row);
	}

	@Override
	public void handleFirst() {
		table.setRowSelectionInterval(0, 0);
		
	}

	@Override
	public void handlePrev() {
		int row = table.getSelectedRow();
		row--;
		if(row < 0) {
			row = table.getRowCount()-1;
		}
		table.setRowSelectionInterval(row, row);
	}

	@Override
	public void handleLast() {
		table.setRowSelectionInterval(table.getRowCount()-1, table.getRowCount()-1);
	}

}