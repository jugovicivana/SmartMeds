package controller;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.swing.JLabel;
import javax.swing.JOptionPane;

import dbManipulation.DbManipulation;
import model.LoginModel;
import model.Model;
import view.frame.LoginView;
import view.frame.MainView;

/**
 * Klasa LoginController upravlja procesom prijavljivanja korisnika u aplikaciju.
 * Preuzima korisnicke podatke iz prikaza (LoginView), prosljeđuje ih modelu (LoginModel) za provjeru,
 * i na osnovu rezultata odlucuje da li ce otvoriti glavnu aplikaciju ili prikazati poruku o grešci.
 * @author G1
 */

public class LoginController {
    private LoginModel loginModel;
    private LoginView loginView;

    /**
     * Konstruktor klase LoginController povezuje model prijave (LoginModel) i prikaz prijave (LoginView),
     * sluša akcije korisnika (kao što je klik na dugme za prijavu),
     * provjerava unijete podatke i, ako su tacni, otvara glavnu prozorsku aplikaciju.
     * 
     * 
	 * @param loginModel model za provjeru podataka
	 * @param loginView prikaz za unos podataka
     */
    public LoginController(LoginModel loginModel, LoginView loginView, String xml) {
        this.loginModel = loginModel;
        this.loginView = loginView;
 
        this.loginView.getLoginButton().addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                String username = loginView.getUsername();
                String password = loginView.getPassword();
                
                loginModel.login(username, password);
               
    			if(loginModel.getAccessLevel() > -1) {
    				loginModel.setUsername(username);
    				loginModel.setPassword(password);
    				loginView.setVisible(false);
    				openMainWindow(xml);
    			}
    			else {
    				JOptionPane.showMessageDialog(loginView, "Greska! Nisu uneseni ispravni podaci.", "Error", JOptionPane.ERROR_MESSAGE);

            }}
        });
    }

 
    private void openMainWindow(String xml) {
        Model model = new Model(loginModel.getUserId(), loginModel.getAccessLevel(), xml); 
        MainView view=new MainView(model);
        new Controller(model, view);
    }
}