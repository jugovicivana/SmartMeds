package view.frame.toolbar;

import java.awt.Color;
import java.awt.Dimension;
import java.awt.Font;
import java.awt.event.ActionListener;

import javax.swing.BorderFactory;
import javax.swing.Box;
import javax.swing.JButton;
import javax.swing.JToolBar;

import listeners.ToolbarItemsActionListener;
import view.frame.toolbar.categories.ConfirmToolbar;
import view.frame.toolbar.categories.NavigationToolbar;
import view.frame.toolbar.categories.ReportToolbar;
import view.frame.toolbar.categories.StateToolbar;
/**
 * Klasa TableToolbar predstavlja alatnu traku koja sadrži razlicite kategorije dugmadi za navigaciju, stanje, potvrdu i izvještaje.
 * @author G1
 */
public class TableToolbar extends JToolBar {

	private static final long serialVersionUID = 1L;
	
	private NavigationToolbar navToolbar;
	private StateToolbar stateToolbar;
	private ConfirmToolbar confirmToolbar;
	private ReportToolbar reportToolbar;
	private ActionListener actionListener = null;
	JButton idleButton = null;
	
	public TableToolbar() {
		this.setBackground(new Color(193,242,176));
		setBorder(BorderFactory.createMatteBorder(0, 0, 1, 0, new Color(50,134,29)));

		
		navToolbar = new NavigationToolbar();
		stateToolbar = new StateToolbar();
		confirmToolbar = new ConfirmToolbar();
		reportToolbar = new ReportToolbar();
		
		
		
		add(navToolbar);
		addSeparator();
		add(stateToolbar);
		addSeparator();
		add(confirmToolbar);
		addSeparator();
		add(reportToolbar);
        add(Box.createHorizontalGlue());

		
		
		actionListener = new ToolbarItemsActionListener();
		
		idleButton = new JButton("Zatvori tabelu");
		idleButton.addActionListener(actionListener);
		idleButton.setActionCommand("close-table");
		idleButton.setBackground(new Color(102, 204, 102));
	    idleButton.setForeground(Color.WHITE);
	    idleButton.setOpaque(true);
	    idleButton.setBorder(BorderFactory.createLineBorder(new Color(34, 139, 34), 2));
	    idleButton.setFont(new Font("Arial", Font.BOLD, 14));
	    idleButton.setPreferredSize(new Dimension(120, 40)); 
		
		add(idleButton);
				
	}
	
	
	public JButton getIdleButton() {
		return idleButton;
	}


	public NavigationToolbar getNavToolbar() {
		return navToolbar;
	}

	public StateToolbar getStateToolbar() {
		return stateToolbar;
	}

	public ConfirmToolbar getConfirmToolbar() {
		return confirmToolbar;
	}

	public ReportToolbar getReportToolbar() {
		return reportToolbar;
	}
}
