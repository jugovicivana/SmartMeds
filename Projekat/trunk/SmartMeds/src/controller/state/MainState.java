package controller.state;

import java.util.ArrayList;
import java.util.List;

import javax.swing.JOptionPane;
import javax.swing.ListSelectionModel;
import javax.swing.event.ListSelectionEvent;
import javax.swing.table.TableModel;

import view.frame.MainView;
import view.frame.form.FormPanel;
import view.frame.menubar.Menubar;
import view.frame.statusbar.StatusBar;
import view.frame.table.Table;
import view.frame.toolbar.TableToolbar;


/**
 * Apstraktna klasa koja definise zajednicko ponasanje za sva stanja aplikacije
 * @author G1
 */
public abstract class MainState implements IAppState {
	
	protected MainView appContext;
	protected Table table;
	protected FormPanel form;
	protected TableToolbar toolbar;
	protected StatusBar statusbar;
	protected Menubar menubar;
	
	
	/**
	 * Konstruktor koji inicijalizuje MainState
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 */
	public MainState(MainView appContext) {

		this.appContext = appContext;
		table = appContext.getMainTable();
		form = appContext.getFormPanel();
		menubar = appContext.getMenubar();
		toolbar = appContext.getToolbar();
		statusbar = appContext.getStatusbar();
		
	}
	
	/**
	 * Metoda za obradu dogadjaja selekcije reda u tabeli od strane korisnika u zavisnosti od stanja aplikacije
	 */
	protected abstract void handleSpecificSelection();
	/**
	 * Metoda za definisanje ponasanja Submit dugmeta u razlicitim stanjima aplikacije
	 */
	protected abstract void handleSpecificSubmit();
	

	@Override
	public void handleSelectionChanged(ListSelectionEvent e) {

		boolean selectionHappened = handleSelectionCommon(e);
		if(selectionHappened) {
			handleSpecificSelection();
		}
	}

	@Override
	public void handleCreate() {
		
	}

	@Override
	public void handleChange() {
		
	}

	@Override
	public void handleDelete() {
		
	}

	@Override
	public void handleCancel() {
		
	}

	@Override
	public void handleSubmit() {

		if(!form.validateInputs()) {
			JOptionPane.showMessageDialog(null, "Potrebno je ispravno popuniti sva polja!");
		}
		else {
			handleSpecificSubmit();
		}
	}
	
	private boolean handleSelectionCommon(ListSelectionEvent e) {
		boolean selectionHappened = false;
		
		if(e.getValueIsAdjusting()) {
			return selectionHappened;
		}
		
		TableModel tblModel = appContext.getMainTable().getModel();
		
		ListSelectionModel lsm = (ListSelectionModel) e.getSource();
		
		if(!lsm.isSelectionEmpty()) {
			int selectedRow = lsm.getMinSelectionIndex();
			List<Object> row = new ArrayList<>();
			
			for(int i=0; i<tblModel.getColumnCount(); i++) {
				row.add(tblModel.getValueAt(selectedRow, i));
			}
			
			form.fillInputs(row);
			form.disableInputs();
			
			selectionHappened = true;
		}
		return selectionHappened;
	}

}
