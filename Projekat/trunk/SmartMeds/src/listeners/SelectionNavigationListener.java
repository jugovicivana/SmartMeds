package listeners;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.JButton;
import javax.swing.SwingUtilities;

import view.frame.form.input.SelectionDialog;



/**
 * Klasa za rukovanje dogadjajem klika na stavke u toolbar-u za prikazanu tabelu iz linked fielda
 * @author G1
 */
public class SelectionNavigationListener implements ActionListener{

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na stavke u toolbar-u pri prikazu tabele linked fielda.
	 */
	@Override
	public void actionPerformed(ActionEvent e) {

	
		
		SelectionDialog selDia = (SelectionDialog) SwingUtilities.getWindowAncestor((JButton)e.getSource());
		switch(e.getActionCommand()) {
		
		case "next1":
			selDia.handleNext();
			break;
		case "prev1":
			selDia.handlePrev();
			break;
		case "last1":
			selDia.handleLast();
			break;
		case "first1":
			selDia.handleFirst();
			break;
		}
	}
}
