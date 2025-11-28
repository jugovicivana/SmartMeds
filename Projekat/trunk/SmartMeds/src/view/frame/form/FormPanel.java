package view.frame.form;
 
import java.awt.Color;
import java.awt.Component;
import java.awt.Dimension;
import java.awt.FlowLayout;
import java.awt.Font;
import java.awt.GridBagConstraints;
import java.awt.GridBagLayout;
import java.awt.Insets;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.swing.BorderFactory;
import javax.swing.JButton;
import javax.swing.JComponent;
import javax.swing.JOptionPane;
import javax.swing.JPanel;

import dbManipulation.DbManipulation;
import model.LoginModel;
import model.table.GeneralTableModel;
import model.tree.TreeElement.Column;
import view.frame.MainView;
import view.frame.form.input.InputFactory;
import view.frame.form.input.InputField;
import view.frame.form.input.LinkedField;
import view.frame.form.input.TextField;
 
/**
* JPanel koji sadrzi formu za dodavanje i izmjenu redova u tabeli.
* @author G1

*/
public class FormPanel extends JPanel {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	public enum SubmitAction {
		CREATE,
		UPDATE;
	}
 
	private GeneralTableModel tableModel = null;
	private List<InputField> inputComponents = new ArrayList<>();
 
	private final JPanel containerPanel = new JPanel(new GridBagLayout());
	private MainView view;
	/**
	 * Inicijalizacija panela na osnovu modela tabele i glavnog okvira
	 * 
	 * @param model model tabele koja se prikazuje
	 * @param mainFrame glavni okvir aplikacije
	 */
	public FormPanel(GeneralTableModel model, MainView view) {
 
		this.tableModel = model;
		this.view = view;
		setLayout(new FlowLayout(FlowLayout.CENTER));
		add(containerPanel);
		setVisible(false);
		setBackground(new Color(80,141,78));
	}
 
	/**
	 * Metoda za postavljanje inputfield-ova na osnovu proslijedjene liste kolona
	 * @param columns kolone za koje je potrebno kreirati inpute
	 */
	public void setInputs(List<Column> columns, String name) {
		boolean firstColumnSkipped = false;
		containerPanel.removeAll();
		inputComponents.clear();
		for(Column column : columns) {
			if(!firstColumnSkipped)
			 {
				firstColumnSkipped=true;
			 }else {
				 String imeKolone=column.getName();
				 if(column.getName().equals("Poslovni saradnik") && LoginModel.accessLevel==4)
					 imeKolone="Poslovni saradnik*";
			InputField input = InputFactory.createInput(column, name, imeKolone);

			inputComponents.add(input);}
			
		}
		addWithLayout();
	}
	/**
	 * Metoda koja rasporedjuje input polja po redovima
	 */	
	private void addWithLayout() {
	    GridBagConstraints gbc = new GridBagConstraints();
	    gbc.insets = new Insets(10, 10, 10, 10); 
	    int row = 0;
	    int col = 0;

	    Color lightGreen = new Color(195,255,147); 
	    Color mediumGreen = new Color(102, 204, 102); 
	    Color darkGreen = new Color(34, 139, 34); 

	    for (InputField input : inputComponents) {
	
	        gbc.gridx = col % 4; 
	        row = col / 4; 
	        gbc.gridy = row; 
	        gbc.anchor = GridBagConstraints.CENTER; 

	        if (input instanceof JComponent) {
	            JComponent jc = (JComponent) input;
	            jc.setBackground(lightGreen);
	            if(jc instanceof TextField) {
	            ((view.frame.form.input.TextField) jc).setForeground(Color.black);
}
	        }
	        
	        containerPanel.add((Component) input, gbc);
	        col++;
	    }

	    JPanel buttonPanel = new JPanel();
	    JButton btnSubmit = new JButton("Potvrdi");
	    btnSubmit.addActionListener((e) -> view.getAppState().handleSubmit());
	    JButton btnCancel = new JButton("Odustani");
	    btnCancel.addActionListener((e) -> view.getAppState().handleCancel());

	    btnSubmit.setBackground(mediumGreen);
	    btnSubmit.setForeground(Color.WHITE);
	    btnSubmit.setOpaque(true);
	    btnSubmit.setBorder(BorderFactory.createLineBorder(darkGreen, 2));
	    btnSubmit.setFont(new Font("Arial", Font.BOLD, 14));
	    btnSubmit.setPreferredSize(new Dimension(120, 40)); 

	    btnCancel.setBackground(mediumGreen);
	    btnCancel.setForeground(Color.WHITE);
	    btnCancel.setOpaque(true);
	    btnCancel.setBorder(BorderFactory.createLineBorder(darkGreen, 2));
	    btnCancel.setFont(new Font("Arial", Font.BOLD, 14)); 
	    btnCancel.setPreferredSize(new Dimension(120, 40)); 

	    buttonPanel.add(btnSubmit);
	    buttonPanel.add(btnCancel);
	    buttonPanel.setBackground(lightGreen);

	    gbc.gridx = 0;
	    gbc.gridy = row + 1;
	    gbc.gridwidth = 4; 
	    gbc.anchor = GridBagConstraints.CENTER;
	    containerPanel.add(buttonPanel, gbc);

	    containerPanel.setBorder(BorderFactory.createTitledBorder(BorderFactory.createLineBorder(darkGreen, 2), "Podaci"));
	    containerPanel.setBackground(lightGreen);

	    containerPanel.revalidate();
	    containerPanel.repaint();
	}


	public void setTableModel(GeneralTableModel model, String name) {
		tableModel = model;
		if(model!=null) {
		setInputs(model.getColumns(), name);
		setVisible(true);}
	}
	

	/**
	 * Popunjava input polja podacima iz selektovanog reda u tabeli
	 * @param row lista objekata koja predstavlja vrijednosti u selektovanom redu
	 */
	public void fillInputs(List<Object> row) {
		for(int i=0; i<row.size()-1; i++) {
			inputComponents.get(i).setValue(row.get(i+1));

		}
	}
	/**
	 * Provjera da li su popunjena sva obavezna polja
	 * @return true ako su sva obavezna polja popunjena, u suprotnom false
	 */
	public boolean validateInputs() {
		DbManipulation dbManip = DbManipulation.dbManipulations.get(0);
		int idRecepta=0;
		int idLijeka=0;
		int lijek=-1;
		int idLijekP=0;
		int idLijekCS=0;

		String kolicina1="";
		int brojKol=0;
		int brojKol1=0;

		boolean recepttt=false;
		int idStavka=0;
		
		for(InputField input : inputComponents) {
			Boolean isBlank;
			try {
				isBlank=((String) input.getValue()).trim().isBlank();
				

			} catch (Exception e) {
				isBlank=false;
			}
			
			if(input.getName().equals("Broj recepta") && view.getStatusbar().getState().equals("Kreiranje"))
			{ 
				String query="SELECT [Broj recepta] FROM Recept WHERE [Broj recepta]='"+input.getValue().toString()+"'";
				try {
					PreparedStatement statement = dbManip.getConnection().prepareStatement(query);
					ResultSet resultSet = statement.executeQuery();
					String recept="";
					while(resultSet.next())
					{
						 recept=resultSet.getString("Broj recepta");					
					}
					if(recept!="")
						{
						JOptionPane.showMessageDialog(null, "Recept sa unesenim brojem već postoji.");
						return false;
						}
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
			if(view.getMainPanel().getTableName().equals("Stavka maloprodaje"))
			{
				
				if(input.getName().equals("Lijek u poslovnici")) 
				{
					idLijekP=(int) input.getValue();
					input.setValue(input.getValue());
					recepttt=((LinkedField) input).isReceptKlasa();
					
				}
				else if(input.getName().equals("Identifikator") && view.getStatusbar().getState().equals("Uređivanje"))
				{
					String str=input.getValue().toString();
					idStavka=Integer.parseInt(str);
					
				}
				
				else if(input.getName().equals("Kolicina prodatog lijeka")) 
				{
					kolicina1=input.getValue().toString();
					brojKol = Integer.parseInt(kolicina1);

				}
				
				else if(input.getName().equals("Recepti"))
				{
					
					if(input.getValue()==null) 
					{
						if(recepttt) 
						{
							JOptionPane.showMessageDialog(null, "Potrebno unijeti recept za odabrani lijek.");
							return false;
						}
					}
				}
			}
			if(view.getMainPanel().getTableName().equals("Stavka veleprodaje"))
			{
				if(input.getName().equals("Lijek u centralnom skladištu")) 
				{
					idLijekCS=(int) input.getValue();
					
				}
				else if(input.getName().equals("Identifikator") && view.getStatusbar().getState().equals("Uređivanje"))
				{
					String str=input.getValue().toString();
					idStavka=Integer.parseInt(str);
				}
				
				else if(input.getName().equals("Kolicina prodatog lijeka")) 
				{
					kolicina1=input.getValue().toString();
					brojKol1 = Integer.parseInt(kolicina1);
				}
				
			}
			
			
			if(view.getMainPanel().getTableName().equals("Lijek na receptu")) {

				if(input.getName().equals("Recept"))
				{
					idRecepta=(int) input.getValue();
				}
				if(input.getName().equals("Lijek na receptu"))
				{
					idLijeka=(int) input.getValue();
				}
				
			}
			
			if((input.getValue() == null || isBlank) && !input.isNullable() && !input.isAutoIncrement()) {
			
				return false;
			}
		}
		
		if(view.getMainPanel().getTableName().equals("Stavka maloprodaje")) 
		{
			String query="SELECT Kolicina FROM [Lijek u poslovnici] WHERE [Identifikator]="+idLijekP;
			String query2="SELECT [Kolicina prodatog lijeka] FROM [Stavka maloprodaje] WHERE Identifikator="+idStavka;			
			
			int dostupnaKolicinaUPoslovnici=0;
			
			try {
				PreparedStatement statement = dbManip.getConnection().prepareStatement(query);
				ResultSet resultSet = statement.executeQuery();
				
				while(resultSet.next())
				{
					dostupnaKolicinaUPoslovnici=resultSet.getInt("Kolicina");					
				}
				
				if(view.getStatusbar().getState().equals("Kreiranje")) {
				if(dostupnaKolicinaUPoslovnici<brojKol)
					{
					JOptionPane.showMessageDialog(null, "Izabrana kolicina veca od dostupne.");
					return false;
					}
			} }catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			int kolicinaNaStavci=0;
			if(view.getStatusbar().getState().equals("Uređivanje")) {
				
				try {
				PreparedStatement statement1 = dbManip.getConnection().prepareStatement(query2);
				ResultSet resultSet1 = statement1.executeQuery();
				
				while(resultSet1.next())
				{
					kolicinaNaStavci=resultSet1.getInt("Kolicina prodatog lijeka");					
				}
				
				if(dostupnaKolicinaUPoslovnici+kolicinaNaStavci<brojKol)
					{
						JOptionPane.showMessageDialog(null, "Izabrana kolicina veca od dostupne.");
					return false;
					}
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			}
			
			
			
		}
		
		if(view.getMainPanel().getTableName().equals("Stavka veleprodaje")) 
		{
			String query="SELECT Kolicina FROM [Lijek u centralnom skladištu] WHERE [Identifikator]="+idLijekCS;
			String query2="SELECT [Kolicina prodatog lijeka] FROM [Stavka veleprodaje] WHERE Identifikator="+idStavka;
			int dostupnaKolicinaUCS=0;
			
			try {
				PreparedStatement statement = dbManip.getConnection().prepareStatement(query);
				ResultSet resultSet = statement.executeQuery();
				
				while(resultSet.next())
				{
					dostupnaKolicinaUCS=resultSet.getInt("Kolicina");					
				}
				
				if(view.getStatusbar().getState().equals("Kreiranje")) {

				if(dostupnaKolicinaUCS<brojKol1)
					{
					JOptionPane.showMessageDialog(null, "Izabrana kolicina veca od dostupne.");
					return false;
					}
			} }catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			int kolicinaNaStavci=0;
			if(view.getStatusbar().getState().equals("Uređivanje")) {
				
				try {
				PreparedStatement statement1 = dbManip.getConnection().prepareStatement(query2);
				ResultSet resultSet1 = statement1.executeQuery();
				
				while(resultSet1.next())
				{
					kolicinaNaStavci=resultSet1.getInt("Kolicina prodatog lijeka");					
				}
				if(dostupnaKolicinaUCS+kolicinaNaStavci<brojKol1)
					{
						JOptionPane.showMessageDialog(null, "Izabrana kolicina veca od dostupne.");
					return false;
					}
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			}
			
			
			
		}
		if(view.getMainPanel().getTableName().equals("Lijek na receptu") && view.getStatusbar().getState().equals("Kreiranje")) {
		String query="SELECT [Identifikator lijeka] FROM [Lijek na receptu] WHERE [Identifikator recepta]="+idRecepta+" AND "
				+ "[Identifikator lijeka]="+idLijeka;
		try {
			PreparedStatement statement = dbManip.getConnection().prepareStatement(query);
			ResultSet resultSet = statement.executeQuery();
			
			while(resultSet.next())
			{
				 lijek=resultSet.getInt("Identifikator lijeka");					
			}
			if(lijek!=-1)
				{
				JOptionPane.showMessageDialog(null, "Uneseni lijek već postoji na receptu.");
				return false;
				}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}}
		return true;
	}
	/**
	 * Onemogucava polja koja se vezu za kolone koje predstavljaju primarne kljuceve.
	 */
	public void disablePrimaryInputs() {
		for(InputField input : inputComponents) {
			if(input.isPrimary()) {
				input.setEnabled(false);
			}
		}
	}
	/**
	 * Onemogucava polja koja se vezu za kolone koje predstavljaju strane kljuceve.
	 */
	public void disableForeignInputs() {
		for(InputField input : inputComponents) {
			if(input.isForeign()) {
				input.setEnabled(false);
			}
		}
	}
	/**
	 * Omogucava sva polja
	 */
	public void enableInputs() {
		for(InputField input : inputComponents) {
			input.setEnabled(true);
		}
	}
	/**
	 * Onemogucava sva polja
	 */
	public void disableInputs() {
		for(InputField input : inputComponents) {
			input.setEnabled(false);		}
	}
	/**
	 * Brise sadrzaj svih polja
	 */
	public void clearAll() {
		for(InputField input : inputComponents) {
			if(input.getName().equals("Oznaka drzave"))
				input.setValue("BIH");
			else if(input.getName().equals("Poslovni sistem"))
				input.setValue("SmartMeds");
			else
			input.setValue(null);
		}
	}
	
	/**
	 * Onemogucava polja ukoliko je to potrebno u nekim tabelama
	 */
	public void disablePoPotrebi() {
		if(view.getMainPanel().getTableName().equals("Nabavka lijeka")) {
			disableInputs();
		for(InputField input : inputComponents) {
			if(input.getName().equals("Status nabavke")) {	
				if((int)input.getValue()==1 || (int)input.getValue()==4)
					input.setEnabled(true);
			}
			}
		}
		else if(view.getMainPanel().getTableName().equals("Prodaja")) 
		{
			disableInputs();
		for(InputField input : inputComponents) {
			if(input.getName().equals("Status prodaje")) {	
				if((int)input.getValue()==1)
					input.setEnabled(true);
			}
			else if(LoginModel.accessLevel==2 && input.getName().equals("Poslovni saradnik"))
			 {	
					input.setEnabled(false);
			}
				else if(LoginModel.accessLevel==4 && input.getName().equals("Poslovni saradnik"))
			 {	
					LinkedField ln=(LinkedField)input;
					
					ln.setNullable(false);
				}
			}
		}
		else if(view.getMainPanel().getTableName().equals("Lijekovi u centralnom skladištu") || view.getMainPanel().getTableName().equals("Lijekovi u našoj poslovnici"))
		{
			for(InputField input : inputComponents) {
				if(input.getName().equals("Lijek")) {	
					input.setEnabled(false);
				}
		}		
			
		}
		else if(view.getMainPanel().getTableName().equals("Stavka nabavke od poslovnog saradnika"))
		{
			disableInputs();
			for(InputField input : inputComponents) {
				if(input.getName().equals("Kolicina nabavljenog lijeka")) {	
					input.setEnabled(true);
				}
				}
			
		}
		else if(view.getMainPanel().getTableName().contains("Stavka nabavke iz ") )
		{
			disableInputs();
			for(InputField input : inputComponents) {
				if(input.getName().equals("Kolicina lijeka")) {	
					input.setEnabled(true);
				}
				}
			
		}
		else if(view.getMainPanel().getTableName().contains("Stavka maloprodaje"))
		{
			disableInputs();
			for(InputField input : inputComponents) {
				if(input.getName().equals("Kolicina prodatog lijeka")) {
					input.setEnabled(true);
				}
				}
			
		}
		else if(view.getMainPanel().getTableName().contains("Stavka veleprodaje"))
		{
			disableInputs();
			for(InputField input : inputComponents) {
				if(input.getName().equals("Kolicina prodatog lijeka")) {	
					input.setEnabled(true);
				}
				}
			
		}
		else if(view.getMainPanel().getTableName().equals("Lijek"))
		{
			
			for(InputField input : inputComponents) {
				if(input.getName().equals("Recept")) {	
					input.setEnabled(false);
				}
				}
			
		}

	}
	
	/**
	 * Onemogucavanje polja po potrebi pri kreiranju.
	 */
	public void disablePoPotrebiCreation() {
		if(view.getMainPanel().getTableName().equals("Nabavka lijeka")) {
		for(InputField input : inputComponents) {
			if(input.getName().equals("Status nabavke")) {	
				input.setEnabled(false);
				input.setValue("U pripremi");			}
			}
		}
		else if(view.getMainPanel().getTableName().equals("Prodaja"))
		{
			for(InputField input : inputComponents) {
				if(input.getName().equals("Status prodaje")) {	
					input.setEnabled(false);
					input.setValue("U pripremi");			}
				
				
			else if(LoginModel.accessLevel==2 && input.getName().equals("Poslovni saradnik"))
			 {	
				input.setEnabled(false);
					
				}		
				else if(LoginModel.accessLevel==4 && input.getName().equals("Poslovni saradnik"))
				 {	
					LinkedField ln=(LinkedField)input;
						
						ln.setNullable(false);
						input.setName("*");
					}
				}
			
		}

	}
	
	
	/**
	 * Kupi vrijednosti iz svih polja
	 * @return HashMap gdje je kljuc ime kolone a vrijednost sadrzaj polja za unos
	 */
	public HashMap<String, Object> getValues(){
		HashMap<String, Object> res = new HashMap<String, Object>();
		for(InputField input : inputComponents) {
			res.put(input.getName(), input.getValue());
		}
		return res;
	}
	/**
	 * Onemogucava polja koja se vezu za kolone koje su autoincrement
	 */
	public void disableAIInputs() {
		for(InputField input : inputComponents) {
			if(input.isAutoIncrement()) {
				input.setEnabled(false);				
			}
		}
	}
	/**
	 * Postavlja fokus na prvi input field koji nije autoincrement
	 */
	public void focusFirst() {
		for(InputField input : inputComponents) {
			if(!input.isAutoIncrement()) {
				input.setFocused();
				break;
			}
		}
	}

}