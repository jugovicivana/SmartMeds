package main;

import controller.LoginController;
import model.LoginModel;
import view.frame.*;
/**
 * MainClass je glavna klasa koja pokreće aplikaciju. 
 * Inicijalizuje model, prikaz i kontroler za ekran za prijavu, a zatim korisniku prikazuje prozor za prijavu.
 * @author G1
 */
public class MainClass {

	/**
	 * Glavna metoda za pokretanje aplikacije.
	 * @param args
	 */
	public static void main(String[] args) {
		/*
		sys -- sifra
		*/
		  LoginModel loginModel = new LoginModel();
	      LoginView loginView = new LoginView("xml/proba.xml");
	      LoginController loginController = new LoginController(loginModel, loginView, "xml/proba.xml");
	 
	      loginView.setVisible(true);
	}

}
