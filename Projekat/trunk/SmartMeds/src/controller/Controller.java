package controller;

import controller.state.IdleState;
import listeners.CustomListSelectionListener;
import listeners.TableToolbarActionListener;
import model.Model;
import view.frame.MainPanel;
import view.frame.MainView;

/**
 * Klasa Controller služi za povezivanje modela (podataka) i prikaza (grafickog interfejsa) u aplikaciji.
 * 
 * U konstruktoru klase se postavljaju listeneri koji reaguju na korisnicke akcije.
 * @author G1
 */

public class Controller {

	private Model model = null;
	private MainView view = null;
	
	TableToolbarActionListener tableToolbarActionListener = null;
	CustomListSelectionListener customListSelectionListener = null;
/**
 * Konstruktor koji inicijalizuje instancu klase Controller na osnovu glavnog prikaza aplikacije i modela.	
 * @param model model aplikacije
 * @param view glavni prikaz aplikacije
 */
	public Controller(Model model, MainView view) {
		this.view = view;
		this.model = model;
		
		this.view.setMainPanel(new MainPanel(model, this.view));
		this.view.editPanel();
		this.view.setAppState(new IdleState(this.view));
	}
}
