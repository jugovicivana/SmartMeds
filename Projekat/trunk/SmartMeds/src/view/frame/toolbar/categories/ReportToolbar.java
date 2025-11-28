package view.frame.toolbar.categories;

import java.awt.Color;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.event.ActionListener;
import java.awt.event.MouseListener;

import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JToolBar;
import javax.swing.plaf.ButtonUI;
import javax.swing.plaf.basic.BasicButtonUI;

import listeners.ToolbarItemMouseListener;
import listeners.ToolbarItemsActionListener;
import view.frame.toolbar.RoundedButton;
/**
 * Klasa ReportToolbar predstavlja alatnu traku koja sadrži
 * dugmad za kreiranje izvjestaja.
 * @author G1
 */
public class ReportToolbar extends JToolBar{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	private JButton btnReport = null;
	
	private ButtonUI buttonUI = null;
	private Toolkit toolkit = null;
	private MouseListener mouseListener = null;
	private ActionListener actionListener = null;
	
	public ReportToolbar() {
		this.setBackground(new Color(193,242,176));
		toolkit = Toolkit.getDefaultToolkit();
		buttonUI = new BasicButtonUI();
		mouseListener = new ToolbarItemMouseListener();
		actionListener = new ToolbarItemsActionListener();
		
		setFloatable(false);
		
		btnReport = new RoundedButton(new ImageIcon(toolkit.getImage("icons/report.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnReport.setUI(buttonUI);
		btnReport.setActionCommand("report");
		btnReport.setToolTipText("Generate Report");
		btnReport.addMouseListener(mouseListener);
		btnReport.addActionListener(actionListener);
		btnReport.setBackground(getBackground());
		btnReport.setEnabled(true);
		
		add(btnReport);
		
	}


	public JButton getBtnReport() {
		return btnReport;
	}
	
 
}
