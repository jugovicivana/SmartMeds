package listeners;

import java.awt.Rectangle;

import javax.swing.event.ListSelectionEvent;
import javax.swing.event.ListSelectionListener;

import controller.state.ActiveState;
import controller.state.SelectedState;
import view.frame.MainView;

/**
 * Klasa implementira ListSelectionListener interface za pracenje promjena selekcije u tabeli.
 * @author G1
 */
public class CustomListSelectionListener implements ListSelectionListener {

	private MainView mainFrame;
	
	/**
	 * Konstruktor koji inicijalizuje listener
	 * @param mainFrame glavni okvir aplikacije koji sadrzi tabelu
	 */
	public CustomListSelectionListener(MainView mainFrame) {

		this.mainFrame = mainFrame;
	}
	
	/**
	 *Metoda za obradu promjene selekcije u tabeli
	 */
	@Override
	public void valueChanged(ListSelectionEvent e) {

		if(!e.getValueIsAdjusting()) {
			mainFrame.getAppState().handleSelectionChanged(e);
			Rectangle rect = mainFrame.getMainTable().getCellRect(mainFrame.getMainTable().getSelectedRow(), 0, true);
			mainFrame.getMainTable().scrollRectToVisible(rect);
			if(mainFrame.getMainTable().getRowCount()>0) {
			if(!(mainFrame.getAppState() instanceof SelectedState)) {
				mainFrame.setAppState(new SelectedState(mainFrame));
			}}
			else
				mainFrame.setAppState(new ActiveState(mainFrame, mainFrame.getMainPanel().getTableName()));
			
		}
	}
}
