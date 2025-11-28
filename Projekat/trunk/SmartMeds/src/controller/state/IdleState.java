package controller.state;
 
import view.frame.MainView;
import view.frame.menubar.items.EditMenu;
//import view.frame.menubar.items.EditMenu;
 
/**
* Stanje mirovanja aplikacije.
* Predstavlja stanje neposredno nakon pokretanja aplikacije i povezivanja na bazu, kada nije izabrana tabela za prikaz, ili stanje u koje se prelazi
* nakon zatvaranja tabele.
* @author G1
*/
public class IdleState extends MainState {
	
	/**
	 * Konstruktor koji inicijalizuje instancu IdleState sa zadatim kontekstom, te dodjeljuje dostupnost dugmadi u zavisnosti
	 * od pristupa korisnika
	 * 
	 * @param appContext kontekst glavnog okvira aplikacije
	 */
	public IdleState(MainView appContext) {
		super(appContext);
		appContext.getStatusbar().setState("Neaktivno stanje");
		this.toolbar.setVisible(false);
		appContext.getStatusbar().setTable("");
		EditMenu editMenu = menubar.getEditMenu();
		editMenu.getItemAccept().setEnabled(false);
		editMenu.getItemDelete().setEnabled(false);
		editMenu.getItemFirst().setEnabled(false);
		editMenu.getItemLast().setEnabled(false);
		editMenu.getItemPrev().setEnabled(false);
		editMenu.getItemNext().setEnabled(false);
		editMenu.getItemReport().setEnabled(true);
		editMenu.getItemEdit().setEnabled(false);
		editMenu.getItemNew().setEnabled(false);
		editMenu.getItemCancel().setEnabled(false);
 
	}
 
	@Override
	protected void handleSpecificSelection() {
 
		form.disablePrimaryInputs();
		appContext.setAppState(new SelectedState(appContext));
	}
 
	@Override
	protected void handleSpecificSubmit() {
	}
	@Override
	public void handleCreate() {
		form.enableInputs();
		form.setVisible(true);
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