package listeners;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.JButton;
import javax.swing.SwingUtilities;

import controller.state.IdleState;
import reports.CustomDynamicReport;
import view.frame.MainView;
import view.frame.form.input.SelectionDialog;


/**
 * Klasa za rukovanje dogadjajem klika na stavke u toolbar-u.
 * @author G1
 */
public class ToolbarItemsActionListener implements ActionListener{

	/**
	 *Metoda na osnovu actionCommand stringa upravlja dogadjajem klika na stavke u toolbar-u.
	 */
	@Override
	public void actionPerformed(ActionEvent e) {

		MainView mainFrame = (MainView) SwingUtilities.getWindowAncestor((JButton)e.getSource());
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
		case "delete":
			mainFrame.getAppState().handleDelete();
			break;
		case "close-table":
	        mainFrame.setAppState(new IdleState(mainFrame));
	        
	        mainFrame.removeTableModel();
			break;
		case "report":
			new CustomDynamicReport(mainFrame);
			break;
		}
		
	
	}
}
