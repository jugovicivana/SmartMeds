package controller.state;

import javax.swing.JOptionPane;

import model.table.CustomTableModel;
import view.frame.MainView;
import view.frame.menubar.items.EditMenu;
import view.frame.toolbar.categories.ConfirmToolbar;
import view.frame.toolbar.categories.NavigationToolbar;
import view.frame.toolbar.categories.ReportToolbar;
import view.frame.toolbar.categories.StateToolbar;

/**
 * Klasa CreationState predstavlja stanje kreiranja u aplikaciji. 
 * Aktivira se prilikom pokretanja forme za unos novog reda u bazu podataka.
 * @author G1
 */
public class CreationState extends MainState {

	/**
	 * Konstruktor koji inicijalizuje instancu CreationState sa zadatim kontekstom, te dodjeljuje dostupnost dugmadi u zavisnosti
	 * od pristupa korisnika
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 */
	
	public CreationState(MainView appContext) {
		super(appContext);
		
		statusbar.setState("Kreiranje");
		toolbar.setVisible(true);
		form.focusFirst();
		
		
		EditMenu editMenu = menubar.getEditMenu();
		StateToolbar stToolbar = toolbar.getStateToolbar();
		ReportToolbar rToolbar = toolbar.getReportToolbar();
		ConfirmToolbar confToolbar = toolbar.getConfirmToolbar();
		NavigationToolbar navToolbar = toolbar.getNavToolbar();
		
		editMenu.getItemAccept().setEnabled(true);
		editMenu.getItemCancel().setEnabled(true);
		editMenu.getItemNew().setEnabled(true);
		
		confToolbar.getBtnAccept().setEnabled(true);
		confToolbar.getBtnCancel().setEnabled(true);
		stToolbar.getBtnNew().setEnabled(true);
		
//		EDIT
		editMenu.getItemDelete().setEnabled(false);
		editMenu.getItemFirst().setEnabled(false);
		editMenu.getItemLast().setEnabled(false);
		editMenu.getItemPrev().setEnabled(false);
		editMenu.getItemNext().setEnabled(false);
		editMenu.getItemReport().setEnabled(false);
		editMenu.getItemEdit().setEnabled(false);
		
		navToolbar.getBtnFirst().setEnabled(false);
		navToolbar.getBtnLast().setEnabled(false);
		navToolbar.getBtnNext().setEnabled(false);
		navToolbar.getBtnPrev().setEnabled(false);
		
		rToolbar.getBtnReport().setEnabled(false);
		stToolbar.getBtnDelete().setEnabled(false);
		stToolbar.getBtnEdit().setEnabled(false);

		
		this.toolbar.getIdleButton().setEnabled(false);

		
	}

	@Override
	public void handleCreate() {

		form.clearAll();
		form.disableAIInputs();
		form.disableForeignInputs();
		form.disablePoPotrebiCreation();
		                                 
	}

	@Override
	protected void handleSpecificSelection() {

		form.disablePrimaryInputs();
		appContext.setAppState(new SelectedState(appContext));
		
	}

	@Override
	protected void handleSpecificSubmit() {

		boolean success = false;
		CustomTableModel tblModel = (CustomTableModel)table.getModel();
		success = tblModel.addRow(form.getValues());
		
		if(success) {
			JOptionPane.showMessageDialog(null, "Uspjesan unos.");
			form.clearAll();
			form.focusFirst();
			tblModel.getAllData();
			table.revalidate();
			tblModel.fireTableDataChanged();
			appContext.setAppState(new SelectedState(appContext));
			table.setRowSelectionInterval(0, 0);
		}
		else {
			JOptionPane.showMessageDialog(null, "Greska prilikom unosa.");

		}
	}
	
	@Override
	public void handleCancel() {
		form.setVisible(false);
		form.clearAll();
		
		appContext.setAppState(new ActiveState(appContext, ""));
	}

	@Override
	public void handleNext() {

		
	}

	@Override
	public void handleFirst() {

		
	}

	@Override
	public void handlePrev() {

		
	}

	@Override
	public void handleLast() {

		
	}
	
	@Override
	public void handleChange() {
		
	}

}
