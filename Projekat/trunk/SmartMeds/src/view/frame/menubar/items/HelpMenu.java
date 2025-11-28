package view.frame.menubar.items;

import java.awt.Color;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.event.KeyEvent;

import javax.swing.ImageIcon;
import javax.swing.JMenu;
import javax.swing.JMenuItem;
import javax.swing.KeyStroke;

import listeners.MenuHelpActionListener;

/**
 * Help podmeni aplikacije
 * @author G1
 */
public class HelpMenu extends JMenu{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	
	private JMenuItem itemAbout = null;
	
	private Toolkit toolkit = null;
	
	public HelpMenu() {
		
		toolkit = Toolkit.getDefaultToolkit();
		
		setText("Help");
		setMnemonic('H');

		setForeground(new Color(26,83,25));
		itemAbout = new JMenuItem("About");

		itemAbout.setBackground(new Color(220,255,183));
		itemAbout.setForeground(new Color(26, 83, 25));

		itemAbout.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F1, 0));
		itemAbout.setIcon(new ImageIcon(toolkit.getImage("icons/icons/help.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		itemAbout.setActionCommand("about");
		itemAbout.addActionListener(new MenuHelpActionListener());
		
		add(itemAbout);
	}

}
