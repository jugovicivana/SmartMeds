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
 * Klasa StateToolbar predstavlja alatnu traku koja sadrži
 * dugmad za vršenje izmjena nad  redovima u tabeli.
 * @author G1
 */
public class StateToolbar extends JToolBar{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	private JButton btnNew = null;
	private JButton btnEdit = null;
	private JButton btnDelete = null;
	
	private ButtonUI buttonUI = null;
	private Toolkit toolkit = null;
	private MouseListener mouseListener = null;
	private ActionListener actionListener = null;
	
	
	public StateToolbar() {
		this.setBackground(new Color(193,242,176));
		toolkit = Toolkit.getDefaultToolkit();
		buttonUI = new BasicButtonUI();
		mouseListener = new ToolbarItemMouseListener();
		actionListener = new ToolbarItemsActionListener();
		
		setFloatable(false);

		
		btnNew = new RoundedButton(new ImageIcon(toolkit.getImage("icons/new.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnNew.setUI(buttonUI);
		btnNew.setActionCommand("new");
		btnNew.setToolTipText("New");
		btnNew.addMouseListener(mouseListener);
		btnNew.addActionListener(actionListener);
		btnNew.setBackground(getBackground());
		btnNew.setEnabled(true);
		
		btnEdit = new RoundedButton(new ImageIcon(toolkit.getImage("icons/edit.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnEdit.setUI(buttonUI);
		btnEdit.setActionCommand("edit");
		btnEdit.setToolTipText("Edit");
		btnEdit.addMouseListener(mouseListener);
		btnEdit.addActionListener(actionListener);
		btnEdit.setBackground(getBackground());
		btnEdit.setEnabled(true);
		
		btnDelete = new RoundedButton(new ImageIcon(toolkit.getImage("icons/delete.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnDelete.setUI(buttonUI);
		btnDelete.setActionCommand("delete");
		btnDelete.setToolTipText("Delete");
		btnDelete.addMouseListener(mouseListener);
		btnDelete.addActionListener(actionListener);
		btnDelete.setBackground(getBackground());
		btnDelete.setEnabled(true);



		add(btnNew);
		add(btnEdit);
		add(btnDelete);
		
	}


	public JButton getBtnNew() {
		return btnNew;
	}


	public JButton getBtnEdit() {
		return btnEdit;
	}


	public JButton getBtnDelete() {
		return btnDelete;
	}
	
 
}
