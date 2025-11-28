package listeners;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.File;
import java.sql.*;

import javax.swing.JFileChooser;
import javax.swing.JMenuBar;
import javax.swing.JMenuItem;
import javax.swing.JOptionPane;
import javax.swing.JPopupMenu;
import javax.swing.SwingUtilities;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;


import org.w3c.dom.Document;

import controller.LoginController;
import model.LoginModel;
import view.frame.LoginView;
import view.frame.MainView;

/**
 * Klasa za rukovanje dogadjajima za File podmeni
 * @author G1
 */
public class MenuFileActionListener implements ActionListener{

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na opciju u meniju.
	 */
	@Override
	public void actionPerformed(ActionEvent e) {

		JPopupMenu menuItem = (JPopupMenu)((JMenuItem)e.getSource()).getParent();
		MainView mainFrame = (MainView)SwingUtilities
				.getWindowAncestor((JMenuBar)((view.frame.menubar.items.FileMenu)menuItem
						.getInvoker()).getParent());
		switch(e.getActionCommand()) {
		case "exit":
			System.exit(0);
			break;
		case "switch":
			  	JFileChooser fileChooser = new JFileChooser();
		        fileChooser.setFileFilter(new javax.swing.filechooser.FileNameExtensionFilter("XML Fajlovi", "xml"));
		        int returnValue = fileChooser.showOpenDialog(null);

		        if (returnValue == JFileChooser.APPROVE_OPTION) {
		            File selectedFile = fileChooser.getSelectedFile();
		            
					  LoginModel.setAccessLevel(-1);
					  LoginModel.setUserId("-1");
					  LoginModel loginModel = new LoginModel(); 
		              
				      LoginController loginController = new LoginController(loginModel, new LoginView(selectedFile.toString()),selectedFile.toString() );
		            mainFrame.dispose();
		        }
		        break;
		case "logout":
			  LoginModel.setAccessLevel(-1);
			  LoginModel.setUserId("-1");
			  LoginModel loginModel = new LoginModel();
		      LoginView loginView = new LoginView("xml/proba.xml");
		      LoginController loginController = new LoginController(loginModel, loginView, "xml/proba.xml");
		 
			mainFrame.dispose();
		}
	}
	

}
