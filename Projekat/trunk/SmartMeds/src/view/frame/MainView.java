package view.frame;

import java.awt.BorderLayout;
import java.awt.Color;
import java.awt.Toolkit;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.swing.BorderFactory;
import javax.swing.BoxLayout;
import javax.swing.ImageIcon;
import javax.swing.JFrame;
import javax.swing.JPanel;
import javax.swing.table.DefaultTableModel;

import controller.state.IAppState;
import controller.state.IdleState;
import dbManipulation.DbManipulation;
import listeners.CustomListSelectionListener;
import listeners.TableToolbarActionListener;
import model.LoginModel;
import model.Model;
import model.table.CustomTableModel;
import model.table.GeneralTableModel;
import model.tree.TreeElement.Table;
import view.frame.form.FormPanel;
import view.frame.menubar.Menubar;
import view.frame.statusbar.StatusBar;
import view.frame.toolbar.TableToolbar;

/**
 * Klasa MainView predstavlja glavni prozor aplikacije SmartMeds.
 * Ova klasa upravlja osnovnim komponentama korisnickog interfejsa kao što su meni, alatna traka, statusna traka, 
 * i glavni panel za prikaz tabela i formi.
 * 
 * @author G1
 */
public class MainView extends JFrame {

	
	private static final long serialVersionUID = 1L;
	private Model model = null;
	private MainPanel mainPanel = null;
	public void setMainPanel(MainPanel mainPanel) {
		this.mainPanel = mainPanel;
	}

	private IAppState appState;
	private boolean fullAccess=false;
	public static Table staticTable;
	
	 /**
     * Konstruktor klase MainView.
     * 
     * @param model Model aplikacije koji sadrži podatke.
     */
	public MainView(Model model) {
		this.model = model;
		String oj="";
		

		DbManipulation dbManip = DbManipulation.dbManipulations.get(0);
		String queryString = "SELECT Naziv FROM [Organizaciona jedinica] WHERE Oznaka="+LoginModel.oj;
		
		PreparedStatement statement;
		try {
			statement = dbManip.getConnection().prepareStatement(queryString);
			ResultSet resultSet = statement.executeQuery();
			while (resultSet.next()) {
		     oj = resultSet.getString("Naziv");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		
        setTitle("SmartMeds - "+LoginModel.userId+" ("+oj+")");
        setIconImage(new ImageIcon("icons/logo.png").getImage());
        setLayout(new BorderLayout());
        setSize(Toolkit.getDefaultToolkit().getScreenSize());
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setVisible(true);
        setExtendedState(MAXIMIZED_BOTH);
        setBackground(new Color(246,250,185));

       // this.mainPanel = new MainPanel(model, this);
       

//		setAppState(new IdleState(this));


		
	}

	public Model getModel() {
		return model;
	}
	
	public void editPanel() {
		 add(mainPanel);
	        JPanel tablePanel = new JPanel();
	        tablePanel.setLayout(new BoxLayout(tablePanel, BoxLayout.Y_AXIS));
	        tablePanel.setBorder(BorderFactory.createLineBorder(new Color(101,183,65), 3));
	      
	        tablePanel.setBackground(new Color(246,250,185));
	        this.mainPanel.scrollPane.getViewport().setBackground(new Color(246,250,185)); 
	        this.mainPanel.form.setOpaque(false);
	        
	        tablePanel.add(this.mainPanel.scrollPane);
	        tablePanel.add(this.mainPanel.form);


	        add(this.mainPanel.explorer, BorderLayout.WEST);
	        add(tablePanel, BorderLayout.CENTER);
	        add(this.mainPanel.toolbar, BorderLayout.NORTH);

	        
	        setJMenuBar(this.mainPanel.menubar);
	        add(this.mainPanel.statusbar, BorderLayout.SOUTH);
	}

	public MainPanel getMainPanel() {
		return mainPanel;
	}

	 /**
     * Registruje potrebne listenere za toolbar i selekciju tabele.
     * 
     * @param tableToolbarActionListener Listener za akcije na alatnoj traci.
     * @param customListSelectionListener Listener za selekciju u tabeli.
     */
	public void registerOnListeners(TableToolbarActionListener tableToolbarActionListener, CustomListSelectionListener customListSelectionListener) {
		mainPanel.registerOnListeners(tableToolbarActionListener, customListSelectionListener);
	}
	
	public view.frame.table.Table getMainTable() {
		return this.mainPanel.table;
	}
	
	 /**
     * Postavlja model tabele i ime tabele u glavnoj tabeli aplikacije.
     * 
     * @param tableModel Model tabele koji će biti postavljen.
     * @param name Ime tabele.
     */
	public void setTableModel(CustomTableModel tableModel, String name) {
		this.mainPanel.table.setTableModel(tableModel);
		mainPanel.form.setTableModel(tableModel, name);
		mainPanel.setTableName(name);
				
		if((LoginModel.accessLevel==5 && tableModel.getTable().isAdmin())||(LoginModel.accessLevel==4 && tableModel.getTable().isCentral())||
				(LoginModel.accessLevel==3 && tableModel.getTable().isPoslovnica())||(LoginModel.accessLevel==2 && tableModel.getTable().isApotekar())) {

			setFullAccess(true);
		}
		else
		{
			setFullAccess(false);
		}
	}
	
	/**
     * Uklanja model tabele i resetuje pristup.
     */
	public void removeTableModel() {
	    mainPanel.form.setTableModel(null, null);
	    
	    mainPanel.table.setModel(new DefaultTableModel());
	    
	    mainPanel.setTableName(null);

	    setFullAccess(false);
	    
	    this.setAppState(new IdleState(this));
	}
	public void setAppState(IAppState appState) {
		this.appState = appState;
	}
	public boolean isFullAccess() {
		return fullAccess;
	}

	public void setFullAccess(boolean fullAccess) {
		this.fullAccess = fullAccess;
	}

	public IAppState getAppState() {
		return appState;
	}
	
	public FormPanel getFormPanel() {
		return mainPanel.form;
	}

	public TableToolbar getToolbar() {
		return mainPanel.toolbar;
	}

	public StatusBar getStatusbar() {
		return mainPanel.statusbar;
	}

	public Menubar getMenubar() {
		return mainPanel.menubar;
	}
}
