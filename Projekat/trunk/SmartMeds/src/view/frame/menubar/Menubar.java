package view.frame.menubar;

import java.awt.Color;

import javax.swing.JMenuBar;

import view.frame.menubar.items.EditMenu;
import view.frame.menubar.items.FileMenu;
import view.frame.menubar.items.HelpMenu;

/**
 * Meni bar aplikacije
 * @author G1
 */
public class Menubar extends JMenuBar{

	private static final long serialVersionUID = 1L;
	private FileMenu fileMenu;
	private EditMenu editMenu;
	private HelpMenu helpMenu;
	
	public Menubar() {
		this.setBackground(new Color(193,242,176));
		fileMenu = new FileMenu();
		editMenu = new EditMenu();
		helpMenu = new HelpMenu();
		add(fileMenu);
		add(editMenu);
		add(helpMenu);
	}

	public FileMenu getFileMenu() {
		return fileMenu;
	}

	public EditMenu getEditMenu() {
		return editMenu;
	}

	public HelpMenu getHelpMenu() {
		return helpMenu;
	}
	
}
