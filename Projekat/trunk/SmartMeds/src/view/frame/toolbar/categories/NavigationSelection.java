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

import listeners.SelectionNavigationListener;
import listeners.ToolbarItemMouseListener;
import listeners.ToolbarItemsActionListener;
import view.frame.toolbar.RoundedButton;
/**
 * Klasa NavigationSelection predstavlja alatnu traku koja sadrži
 * dugmad za navigaciju koja omogućavaju korisniku da se kreće kroz stavke tabele linked fielda.
 * @author G1
 */
public class NavigationSelection extends JToolBar{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	private JButton btnFirst = null;
	private JButton btnNext = null;
	private JButton btnLast = null;
	private JButton btnPrev = null;
	
	private ButtonUI buttonUI = null;
	private Toolkit toolkit = null;
	private MouseListener mouseListener = null;
	private ActionListener actionListener = null;
	
	
	public NavigationSelection() {
		this.setBackground(new Color(193,242,176));
		toolkit = Toolkit.getDefaultToolkit();
		buttonUI = new BasicButtonUI();
		mouseListener = new ToolbarItemMouseListener();
		actionListener = new SelectionNavigationListener();
		
		setFloatable(false);
		
		btnFirst = new RoundedButton(new ImageIcon(toolkit.getImage("icons/fast-backward.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnFirst.setUI(buttonUI);
		btnFirst.setActionCommand("first1");
		btnFirst.setToolTipText("First");
		btnFirst.addActionListener(actionListener);
		btnFirst.addMouseListener(mouseListener);
		btnFirst.setBackground(getBackground());
		btnFirst.setEnabled(true);
		
		btnNext = new RoundedButton(new ImageIcon(toolkit.getImage("icons/next.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnNext.setUI(buttonUI);
		btnNext.setActionCommand("next1");
		btnNext.setToolTipText("Next");
		btnNext.addMouseListener(mouseListener);
		btnNext.addActionListener(actionListener);
		btnNext.setBackground(getBackground());
		btnNext.setEnabled(true);
		
		btnLast = new RoundedButton(new ImageIcon(toolkit.getImage("icons/fast-forward.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnLast.setUI(buttonUI);
		btnLast.setActionCommand("last1");
		btnLast.setToolTipText("Last");
		btnLast.addMouseListener(mouseListener);
		btnLast.addActionListener(actionListener);
		btnLast.setBackground(getBackground());
		btnLast.setEnabled(true);

		btnPrev = new RoundedButton(new ImageIcon(toolkit.getImage("icons/back.png")
				.getScaledInstance(20, 20, Image.SCALE_SMOOTH)));
		btnPrev.setUI(buttonUI);
		btnPrev.setActionCommand("prev1");
		btnPrev.setToolTipText("Previous");
		btnPrev.addMouseListener(mouseListener);
		btnPrev.addActionListener(actionListener);
		btnPrev.setBackground(getBackground());
		btnPrev.setEnabled(true);

		add(btnFirst);
		add(btnLast);
		add(btnPrev);
		add(btnNext);
		
	}


	public JButton getBtnFirst() {
		return btnFirst;
	}


	public JButton getBtnNext() {
		return btnNext;
	}


	public JButton getBtnLast() {
		return btnLast;
	}


	public JButton getBtnPrev() {
		return btnPrev;
	}
	
 
}
