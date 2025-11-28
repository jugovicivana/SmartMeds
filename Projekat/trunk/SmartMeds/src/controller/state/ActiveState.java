package controller.state;

import java.util.ArrayList;
import java.util.List;

import model.LoginModel;
import view.frame.MainView;
import view.frame.menubar.items.EditMenu;
import view.frame.toolbar.categories.ConfirmToolbar;
import view.frame.toolbar.categories.NavigationToolbar;
import view.frame.toolbar.categories.ReportToolbar;
import view.frame.toolbar.categories.StateToolbar;
/**
 * Klasa ActiveState predstavlja aktivno stanje aplikacije u kontekstu GUI-a.
 * Aktivno stanje predstavlja stanje kada je tabela otvorena, ali nije selektovan red.
 * Ova klasa upravlja interakcijama korisnika u aktivnom stanju aplikacije.
 * @author G1
 */
public class ActiveState extends MainState {
	private static String tableName = "";

	/**
	 * Konstruktor koji inicijalizuje instancu ActiveState sa zadatim kontekstom i nazivom tabele, te dodjeljuje dostupnost dugmadi u zavisnosti
	 * od pristupa korisnika
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 * @param tableName ime tabele koja se prikazuje u prozoru
	 */
	public ActiveState(MainView appContext, String tableName) {
		super(appContext);

		if(tableName != "") ActiveState.tableName = tableName;
		appContext.getStatusbar().setState("Aktivno");
		statusbar.setCurrentRow(-1, -1);
		statusbar.setTable(ActiveState.tableName);
		this.toolbar.setVisible(true);
		form.setVisible(false);
		
		EditMenu editMenu = menubar.getEditMenu();
		StateToolbar stToolbar = toolbar.getStateToolbar();
		ReportToolbar rToolbar = toolbar.getReportToolbar();
		ConfirmToolbar confToolbar = toolbar.getConfirmToolbar();
		NavigationToolbar navToolbar = toolbar.getNavToolbar();
		

		if(appContext.isFullAccess())
		{
			
			editMenu.getItemNew().setEnabled(true);
			editMenu.getItemReport().setEnabled(true);
			stToolbar.getBtnNew().setEnabled(true);
			rToolbar.getBtnReport().setEnabled(true);
			
			if(tableName.contains("Evidencija") )
			{
				editMenu.getItemNew().setEnabled(false);
				editMenu.getItemReport().setEnabled(false);
				stToolbar.getBtnNew().setEnabled(false);
				rToolbar.getBtnReport().setEnabled(false);
			}
			else 
			{
				editMenu.getItemNew().setEnabled(true);
				editMenu.getItemReport().setEnabled(true);
				stToolbar.getBtnNew().setEnabled(true);
				rToolbar.getBtnReport().setEnabled(true);
				
				if(tableName.equals("Prikaz podataka o poslovnom sistemu"))
			{
				editMenu.getItemNew().setEnabled(false);
				stToolbar.getBtnNew().setEnabled(false);
			}	
				else		{
					editMenu.getItemNew().setEnabled(true);
					stToolbar.getBtnNew().setEnabled(true);
				}	
			}
		}
		else
		{
			editMenu.getItemNew().setEnabled(false);
			editMenu.getItemReport().setEnabled(false);
			stToolbar.getBtnNew().setEnabled(false);
			rToolbar.getBtnReport().setEnabled(false);
		}		
		
		
		
		editMenu.getItemAccept().setEnabled(false);
		editMenu.getItemDelete().setEnabled(false);
		editMenu.getItemFirst().setEnabled(false);
		editMenu.getItemLast().setEnabled(false);
		editMenu.getItemPrev().setEnabled(false);
		editMenu.getItemNext().setEnabled(false);
		editMenu.getItemEdit().setEnabled(false);
		editMenu.getItemCancel().setEnabled(false);
		
		stToolbar.getBtnDelete().setEnabled(false);
		stToolbar.getBtnEdit().setEnabled(false);
		confToolbar.getBtnAccept().setEnabled(false);
		confToolbar.getBtnCancel().setEnabled(false);
		navToolbar.getBtnFirst().setEnabled(false);
		navToolbar.getBtnLast().setEnabled(false);
		navToolbar.getBtnNext().setEnabled(false);
		navToolbar.getBtnPrev().setEnabled(false);
		
		this.toolbar.getIdleButton().setEnabled(true);
		
		if(tableName.equals("Izvještaj"))
		{
			editMenu.getItemNew().setEnabled(false);
			editMenu.getItemReport().setEnabled(false);
			stToolbar.getBtnNew().setEnabled(false);
			rToolbar.getBtnReport().setEnabled(false);
		}
		
	}

	@Override
	protected void handleSpecificSelection() {

		int row = table.getSelectedRow();
		int cols = table.getColumnCount();
		if(row >= 0) {
			List<Object> rowData = new ArrayList<>();
			for(int i=0; i<cols; i++) {
				rowData.add(table.getValueAt(row, i));
			}
			form.clearAll();
			form.fillInputs(rowData);
			form.disableInputs();
			form.setVisible(true);
			
		}
		appContext.setAppState(new SelectedState(appContext));
	}

	@Override
	protected void handleSpecificSubmit() {
		
	}
	@Override
	public void handleCreate() {
		form.enableInputs();
		form.disableAIInputs();
//		form.disablePrimaryInputs();
		form.disableForeignInputs();
		form.setVisible(true);

		form.disablePoPotrebiCreation();
		appContext.setAppState(new CreationState(appContext));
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

}
