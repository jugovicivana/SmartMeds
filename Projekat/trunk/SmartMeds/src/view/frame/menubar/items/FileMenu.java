package view.frame.menubar.items;

import java.awt.Color;
import java.awt.Image;
import java.awt.Toolkit;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.KeyEvent;

import javax.swing.ImageIcon;
import javax.swing.JMenu;
import javax.swing.JMenuItem;
import javax.swing.JSeparator;
import javax.swing.KeyStroke;

import listeners.MenuFileActionListener;

/**
 * File podmeni aplikacije
 * @author G1
 */
public class FileMenu extends JMenu{

	private static final long serialVersionUID = 1L;
	
	private JMenuItem switchXML = null;
	private JMenuItem logout = null;
	private JMenuItem exit = null;
	
	private Toolkit toolkit = null;
	
	private ActionListener actionListener = null;
	
	public FileMenu() {
		
		toolkit = Toolkit.getDefaultToolkit();
		actionListener = new MenuFileActionListener();
		
		setText("File");
		setMnemonic('F');
		setForeground(new Color(26,83,25));
		switchXML = new JMenuItem("Switch XML");
		switchXML.setBackground(new Color(220,255,183));
		switchXML.setForeground(new Color(26, 83, 25));

		switchXML.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_S, ActionEvent.CTRL_MASK | ActionEvent.SHIFT_MASK));
		switchXML.setActionCommand("switch");
		switchXML.addActionListener(actionListener);
		switchXML.setIcon(new ImageIcon(toolkit.getImage("icons/icons/switchXML.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		
		logout = new JMenuItem("Log out");
		logout.setBackground(new Color(220,255,183));
		logout.setForeground(new Color(26, 83, 25));

		logout.setActionCommand("logout");
		logout.addActionListener(actionListener);
		logout.setIcon(new ImageIcon(toolkit.getImage("icons/icons/logout.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));

		exit = new JMenuItem("Exit");
		exit.setBackground(new Color(220,255,183));
		exit.setForeground(new Color(26, 83, 25));

		exit.setAccelerator(KeyStroke.getKeyStroke(KeyEvent.VK_F4, ActionEvent.ALT_MASK));
		exit.setActionCommand("exit");
		exit.addActionListener(actionListener);
		exit.setIcon(new ImageIcon(toolkit.getImage("icons/icons/exit.png")
				.getScaledInstance(15, 15, Image.SCALE_SMOOTH)));
		
		add(switchXML);
		add(new JSeparator());
		add(logout);
		add(new JSeparator());
		add(exit);
	}
	

}
