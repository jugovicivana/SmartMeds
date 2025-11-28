package listeners;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.JMenuBar;
import javax.swing.JMenuItem;
import javax.swing.JPopupMenu;
import javax.swing.SwingUtilities;

import view.frame.MainView;
import view.frame.menubar.items.EditMenu;

/**
 * Klasa koja upravlja dogadjajima za Edit meni u MenuBar-u
 * @author G1
 */
public class MenuEditActionListener implements ActionListener {

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na opciju u meniju.
	 */
	@Override
	public void actionPerformed(ActionEvent e) {
		JPopupMenu menuItem = (JPopupMenu)((JMenuItem)e.getSource()).getParent();
		MainView mainFrame = (MainView)SwingUtilities
				.getWindowAncestor((JMenuBar)((EditMenu)menuItem.getInvoker()).getParent());
		switch(e.getActionCommand()) {
		case "new":
			mainFrame.getAppState().handleCreate();
			break;
		case "edit":
			mainFrame.getAppState().handleChange();
			break;
		case "next":
			mainFrame.getAppState().handleNext();
			break;
		case "delete":
			mainFrame.getAppState().handleDelete();
			break;
			case "prev":
			mainFrame.getAppState().handlePrev();
			break;
		case "last":
			mainFrame.getAppState().handleLast();
			break;
		case "first":
			mainFrame.getAppState().handleFirst();
			break;
		case "accept":
			mainFrame.getAppState().handleSubmit();
			break;
		case "cancel":
			mainFrame.getAppState().handleCancel();
			break;
		}
	}
	

}
