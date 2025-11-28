package view.frame;

import java.awt.BorderLayout;
import java.awt.Color;

import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTable;

import listeners.CustomListSelectionListener;
import listeners.TableToolbarActionListener;
import model.Model;
import model.table.CustomTableModel;
import view.frame.explorer.ExplorerPanel;
import view.frame.form.FormPanel;
import view.frame.menubar.Menubar;
import view.frame.statusbar.StatusBar;
import view.frame.table.Table;
import view.frame.toolbar.TableToolbar;

/**
 * Klasa MainPanel predstavlja glavni panel korisnickog interfejsa aplikacije.
 * Ovaj panel sadrži glavne komponente kao što su alatna traka, meni, tabela, panel za unos podataka (form), 
 * panel za navigaciju (explorer), i statusna traka.
 * 
 * @param model Model aplikacije koji sadrži podatke.
 * @param view  Glavni prozor aplikacije koji koristi ovaj panel.
 * @author G1
 */
public class MainPanel extends JPanel {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	private Model model = null;
	private MainView view;

	public TableToolbar toolbar = null;
	public Menubar menubar;
	public Table table = null;
	public FormPanel form = null;
	public ExplorerPanel explorer = null;
	public JScrollPane scrollPane;
	public StatusBar statusbar;
	private String tableeeName="";
	
	 /**
     * Konstruktor klase MainPanel.
     * 
     * @param model Model aplikacije koji sadrži podatke.
     * @param view  Glavni prozor aplikacije koji koristi ovaj panel.
     */
	public MainPanel(Model model, MainView view) {
		this.model = model;
		this.view=view;
		this.table = new Table(new CustomTableModel());
		this.table.getSelectionModel().addListSelectionListener(new CustomListSelectionListener(this.view));
		explorer = new ExplorerPanel(model);
		explorer.setBackground(new Color(246,250,185));
		setBackground(new Color(246,250,185));
		
		menubar = new Menubar();

		scrollPane=new JScrollPane(table);
		scrollPane.setBackground(new Color(80,141,78));
		
		toolbar = new TableToolbar();

		form = new FormPanel(new CustomTableModel(), view);

        statusbar = new StatusBar();
	}

	public Model getModel() {
		return model;
	}

	public TableToolbar getToolbar() {
		return toolbar;
	}

	public Table getTable() {
		return table;
	}

	public FormPanel getForm() {
		return form;
	}
	
	public void refreshFormPanel() {
		remove(form);
		form = new FormPanel(new CustomTableModel(), view);
		add(form,BorderLayout.SOUTH);
	}
	
	public void registerOnListeners(TableToolbarActionListener tableToolbarActionListener, CustomListSelectionListener customListSelectionListener) {
		//toolbar.registerOnListeners(tableToolbarActionListener);
		table.getSelectionModel().addListSelectionListener(customListSelectionListener);
	}
	

	
	public Menubar getMenubar() {
		return menubar;
	}

	public void setMenubar(Menubar menubar) {
		this.menubar = menubar;
	}
	public void setTableName(String name) {
		this.tableeeName=name;
	}
	public String getTableName() {
		return this.tableeeName;
	}
}
