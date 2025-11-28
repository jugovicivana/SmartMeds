package view.frame.toolbar.categories;

import java.awt.Color;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.MouseListener;

import javax.swing.ImageIcon;
import javax.swing.JButton;
import javax.swing.JToolBar;
import javax.swing.plaf.ButtonUI;
import javax.swing.plaf.basic.BasicButtonUI;

import controller.state.IdleState;
import listeners.ToolbarItemMouseListener;
import listeners.ToolbarItemsActionListener;
import view.frame.MainView;
import view.frame.toolbar.RoundedButton;
/**
 * Klasa ConfirmToolbar predstavlja alatnu traku sa dugmadima
 * za potvrdu ili otkazivanje akcije.
 * @author G1
 */
public class ConfirmToolbar extends JToolBar{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	private RoundedButton btnAccept = null;
	private RoundedButton btnCancel = null;
	
	private ButtonUI buttonUI = null;
	private Toolkit toolkit = null;
	private MouseListener mouseListener = null;
	private ActionListener actionListener = null;
	
	
	public ConfirmToolbar() {
	
		buttonUI = new BasicButtonUI();
		mouseListener = new ToolbarItemMouseListener();
		actionListener = new ToolbarItemsActionListener();
		this.setBackground(new Color(193,242,176));
		setFloatable(false);

		Toolkit toolkit = Toolkit.getDefaultToolkit();
		ImageIcon acceptIcon = new ImageIcon(toolkit.getImage("icons/checked.png").getScaledInstance(20, 20, Image.SCALE_SMOOTH));
		ImageIcon cancelIcon = new ImageIcon(toolkit.getImage("icons/cancel.png").getScaledInstance(20, 20, Image.SCALE_SMOOTH));

		btnAccept = new RoundedButton(acceptIcon);
		btnAccept.setUI(buttonUI);
		btnAccept.setActionCommand("accept");
		btnAccept.setToolTipText("Accept");
		btnAccept.addMouseListener(mouseListener);
		btnAccept.addActionListener(actionListener);
		btnAccept.setEnabled(true);
		btnAccept.setBackground(getBackground());
		
		btnCancel = new RoundedButton(cancelIcon);
		btnCancel.setUI(buttonUI);
		btnCancel.setActionCommand("cancel");
		btnCancel.setToolTipText("Cancel");
		btnCancel.addMouseListener(mouseListener);
		btnCancel.addActionListener(actionListener);
		btnCancel.setEnabled(true);
		btnCancel.setBackground(getBackground());
		
		add(btnAccept);
		add(btnCancel);
		
		
	
	
	}


	public JButton getBtnAccept() {
		return btnAccept;
	}


	public JButton getBtnCancel() {
		return btnCancel;
	}
	
 
}
