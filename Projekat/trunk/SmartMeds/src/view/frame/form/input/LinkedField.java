package view.frame.form.input;

import java.awt.Color;
import java.awt.Component;
import java.awt.Dimension;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.swing.JButton;
import javax.swing.JComponent;
import javax.swing.JPanel;
import dbManipulation.DbManipulation;
import model.LoginModel;
import model.table.CustomTableModel;
import model.table.GeneralTableModel;
import model.tree.TreeElement.Column;
import view.frame.table.Table;

/**
 * Povezano polje za kolone koje predstavljaju strane kljuceve u tabeli. Omogucava izbor i prikaz na osnovu relevantnih podataka.
 * @author G1
 */
public class LinkedField extends JPanel implements InputField{

	private static final long serialVersionUID = 1L;
	private final InputField field;
	private final String refColumn;
	private final String refTable;
	private Table tableView;
	private JButton button;
    private Color originalForeground; 
    private String namename="";
	public boolean ReceptKlasa=false;
	public Column column;
	
	/**
	 * Konstruktor za inicijalizaciju povezanog polja
	 * 
	 * @param field tekstualno polje u kom ce se prikazivati vrijednost
	 * @param refTable tabela na koju se odnosi strani kljuc
	 * @param refColumn kolona koja se prikazuje
	 * @param name tabela koja se trenutno koristi
	 * @param column kolona u tabeli
	 */
	public LinkedField(InputField field, String refTable, String refColumn, String name, Column column) {

		this.field = field;
		this.refColumn = refColumn;
		this.refTable = refTable;
		this.namename=name;
		this.column=column;
		DbManipulation dbManip = DbManipulation.dbManipulations.get(0);
	
		try {
			String queryString = "SELECT * FROM [" + refTable + "]";
			if(name.equals("Lijek u poslovnici") && refTable.equals("Organizaciona jedinica")) {
				queryString = queryString.concat(" WHERE [Tip organizacione jedinice]='P'");
			}
			else if(name.equals("Lijekovi u centralnom skladištu") && refTable.equals("Organizaciona jedinica")) {
				queryString = queryString.concat(" WHERE [Tip organizacione jedinice]='C'");
			}
			else if((name.equals("Stavka nabavke od poslovnog saradnika") || name.equals("Stavka nabavke iz centralnog skladista") || name.equals("Stavka nabavke iz poslovnice")) && refTable.equals("Nabavka lijeka")) {
				queryString=queryString.concat(" WHERE [Identifikator statusa nabavke]=4 AND [Rb evidencije odgovornog lica]=(SELECT [Zaposleni] FROM [Korisnicki nalog] WHERE [User ID]='"+LoginModel.userId+"')");
				
			}
			else if(name.equals("Stavka maloprodaje") && refTable.equals("Lijek u poslovnici")) {
				queryString="SELECT [Lijek u poslovnici].Identifikator, [Lijek].Naziv AS Lijek, [Organizaciona jedinica].Naziv AS Poslovnica,\r\n"
						+ "[Lijek u poslovnici].Kolicina, [Lijek u poslovnici].Od, [Lijek u poslovnici].Do FROM [Lijek u poslovnici]\r\n"
						+ "\r\n"
						+ "    JOIN   [Lijek]					ON [Lijek u poslovnici].[Identifikator lijeka] = Lijek.Identifikator\r\n"
						+ "	JOIN   [Organizaciona jedinica] ON [Lijek u poslovnici].[Identifikator organizacione jedinice] = [Organizaciona jedinica].Oznaka\r\n"
						+ "	WHERE  [Lijek u poslovnici].[Identifikator organizacione jedinice]="+LoginModel.oj+" AND Do IS NULL";
				
			}
			else if(name.equals("Stavka veleprodaje") && refTable.equals("Lijek u centralnom skladištu")) {
				queryString="SELECT [Lijek u centralnom skladištu].Identifikator, [Lijek].Naziv AS [Naziv lijeka],\r\n"
						+ "		   [Organizaciona jedinica].Naziv AS [Organizaciona jedinica], [Lijek u centralnom skladištu].Kolicina,\r\n"
						+ "		   [Lijek u centralnom skladištu].Od,[Lijek u centralnom skladištu].Do \r\n"
						+ "    FROM [Lijek u centralnom skladištu]\r\n"
						+ "\r\n"
						+ "	JOIN   [Lijek]					ON [Lijek u centralnom skladištu].[Identifikator lijeka] = Lijek.Identifikator\r\n"
						+ "	JOIN   [Organizaciona jedinica] ON [Lijek u centralnom skladištu].[Identifikator organizacione jedinice] = [Organizaciona jedinica].Oznaka\r\n"
						+ "	WHERE Do IS NULL AND [Lijek u centralnom skladištu].[Identifikator organizacione jedinice]="+LoginModel.oj+"\r\n";
			}
			else if(name.equals("Stavka nabavke iz centralnog skladista") && refTable.equals("Lijek u centralnom skladištu"))
			{
				queryString="SELECT [Lijek u centralnom skladištu].Identifikator, [Lijek].Naziv AS [Naziv lijeka],\r\n"
						+ "		   [Organizaciona jedinica].Naziv AS [Organizaciona jedinica], [Lijek u centralnom skladištu].Kolicina,\r\n"
						+ "		   [Lijek u centralnom skladištu].Od,[Lijek u centralnom skladištu].Do \r\n"
						+ "    FROM [Lijek u centralnom skladištu]\r\n"
						+ "\r\n"
						+ "	JOIN   [Lijek]					ON [Lijek u centralnom skladištu].[Identifikator lijeka] = Lijek.Identifikator\r\n"
						+ "	JOIN   [Organizaciona jedinica] ON [Lijek u centralnom skladištu].[Identifikator organizacione jedinice] = [Organizaciona jedinica].Oznaka\r\n"
						+ "WHERE [Lijek u centralnom skladištu].Do IS NULL";
			}
			else if(name.equals("Stavka nabavke iz poslovnice") && refTable.equals("Lijek u poslovnici"))
			{
				queryString="SELECT [Lijek u poslovnici].Identifikator, [Lijek].Naziv AS [Naziv lijeka],\r\n"
						+ "       [Organizaciona jedinica].Naziv AS [Organizaciona jedinica], [Lijek u poslovnici].Kolicina,\r\n"
						+ "       [Lijek u poslovnici].Od, [Lijek u poslovnici].Do\r\n"
						+ "FROM [Lijek u poslovnici]\r\n"
						+ "JOIN [Lijek] ON [Lijek u poslovnici].[Identifikator lijeka] = Lijek.Identifikator\r\n"
						+ "JOIN [Organizaciona jedinica] ON [Lijek u poslovnici].[Identifikator organizacione jedinice] = [Organizaciona jedinica].Oznaka\r\n"
						+ "WHERE [Lijek u poslovnici].Do IS NULL AND [Lijek u poslovnici].[Identifikator organizacione jedinice] !=\r\n"
						+ "(SELECT [Raspored na radna mjesta].[Organizaciona jedinica] FROM [Raspored na radna mjesta] WHERE Zaposleni =\r\n"
						+ "(SELECT Zaposleni FROM [Korisnicki nalog] WHERE [Korisnicki nalog].[User ID] = '"+LoginModel.userId+"'))";
			}
			else if((name.equals("Lijekovi u našoj poslovnici") || name.equals("Stavka maloprodaje") || name.equals("Stavka veleprodaje")) && refTable.equals("Organizaciona jedinica"))
			{
				queryString="SELECT Oznaka, Naziv, [Tip organizacione jedinice], Adresa, Telefon, email FROM [Organizaciona jedinica]"
						+ "WHERE Oznaka="+LoginModel.oj;
			}
			else if((name.equals("Stavka nabavke od poslovnog saradnika") || name.equals("Lijekovi u našoj poslovnici") || name.equals("Lijekovi u centralnom skladištu")) && refTable.equals("Lijek")) {
			queryString=queryString.concat(" WHERE [U upotrebi]=1");
				
			}
			else if(( name.equals("Stavka maloprodaje") || name.equals("Stavka veleprodaje"))&& refTable.equals("Prodaja"))
			{
				queryString=queryString.concat("WHERE [Prodaja].[Rb evidencije prodavca]=(SELECT Zaposleni FROM [Korisnicki nalog] "
						+ "WHERE [Korisnicki nalog].[User ID] = '"+LoginModel.userId+"') AND [Prodaja].[Identifikator metode placanja]=1");
				
			}
			else if( name.equals("Stavka maloprodaje")&& refTable.equals("Recept"))
			{
				queryString=queryString.concat("WHERE [Trenutne obnove]<[Maksimalne obnove]");
			}
			
			PreparedStatement statement = dbManip.getConnection().prepareStatement(queryString);
			ResultSet resultSet = statement.executeQuery();
			CustomTableModel tblModel = new CustomTableModel(resultSet);

			
			this.tableView = new Table(tblModel);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		button = new JButton("...");
		button.setPreferredSize(new Dimension(20, 15));
		button.setHorizontalAlignment(JButton.CENTER);
	    button.setVerticalAlignment(JButton.CENTER);
	    button.setBackground(new Color(26,77,46));
	    button.setForeground(Color.WHITE);

		
	    if (field instanceof JComponent) {
	        JComponent jcField = (JComponent) field;
	        jcField.setBackground(new Color(195,255,147));
	        jcField.setOpaque(true); 
            originalForeground = jcField.getForeground(); 

	    }
	    
		setName(field.getName());
		
		if(LoginModel.accessLevel==4 && this.getName().equals("Poslovni saradnik"))
			this.setNullable(false);
			    
		button.addActionListener(e->{selectMatchingRow();});
		setReferenceBtn(button);
		add((Component) field);
	}
	
	@Override
	public Object getValue() {

		if(field.getValue() == null) {
			return null;
		}
		
		try {
			DbManipulation dbm = DbManipulation.dbManipulations.get(0);
			Connection conn = dbm.getConnection();
			ResultSet pks;
			pks = conn.getMetaData().getPrimaryKeys(dbm.getDbName(), "pisg1", refTable);
			ResultSet fks = conn.getMetaData().getImportedKeys(dbm.getDbName(), "pisg1", refTable);
			boolean isFk = true;
			List<String> fkeys = new ArrayList<>();
			
			while(fks.next()) {
				fkeys.add(fks.getString("FKCOLUMN_NAME"));
			}
			
			String colName = "";
			while(pks.next() && isFk) {
				colName = pks.getString("COLUMN_NAME");
				isFk = false;
				for(int i=0; i<fkeys.size(); i++) {
					if(colName.equals(fkeys.get(i))) isFk = true;
				}
			}
			
			
			String query = "SELECT [" + colName + "] FROM [" + refTable + "] WHERE [" + refColumn + "]='" + field.getValue() + "'";
			PreparedStatement statement = conn.prepareStatement(query);
			ResultSet primaryKeyRs = statement.executeQuery();
			primaryKeyRs.next();
			
			return primaryKeyRs.getObject(colName);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return null;
	}

	@Override
	public void setValue(Object object) {

		field.setValue(object);	
		if(namename.equals("Stavka maloprodaje"))
		{
			int broj =-1;
			if(field.getName().equals("Lijek u poslovnici")) {
				if(object!=null)
					broj = Integer.parseInt(object.toString());

				String query="SELECT Recept FROM Lijek WHERE Identifikator=(SELECT [Identifikator lijeka] FROM [Lijek u poslovnici] WHERE Identifikator="+broj+")";
				
				DbManipulation dbManip = DbManipulation.dbManipulations.get(0);
				
				PreparedStatement statement;				
				ResultSet resultSet;
				try {
					statement = dbManip.getConnection().prepareStatement(query);
					resultSet = statement.executeQuery();
					Boolean recept=false;
					
					while(resultSet.next()) {
						recept=resultSet.getBoolean("Recept");
					}
					
					if(recept) {
						ReceptKlasa=true;
					}
					else
						ReceptKlasa=false;

				} catch (SQLException e1) {
					e1.printStackTrace();
				}
			}
		}
	}	
	
	public boolean isReceptKlasa() {
		return ReceptKlasa;
	}
	
	/**
	 * Selektuje red u tabeli koji odgovara vrijednosti polja field. 
	 * Metoda pretražuje kolonu u modelu tabele koja odgovara referentnoj koloni 
	 * i poredi vrijednosti iz te kolone sa vrijednošću iz polja.
	 */
	private void selectMatchingRow() {
		GeneralTableModel tableModel = tableView.getTableModel();
		int matchingColumn = tableModel.getIndexOfColumn(refColumn);
		for (int i = 0; i < tableModel.getRowCount(); i++) {
			Object fieldValue = tableModel.getValueAt(i, matchingColumn);
			if (field.getValue() == null) {
				new SelectionDialog(this, tableView, refTable, refColumn, 0);		
				tableView.setRowSelectionInterval(0,0);
				return;
			} else if (field.getValue().equals(fieldValue)){
				new SelectionDialog(this, tableView, refTable, refColumn, i);		
				tableView.setRowSelectionInterval(i, i);
				return;
			}
		}
	}

	@Override
	public void setReferenceBtn(Component btn) {

		field.setReferenceBtn(btn);
		
	}

	@Override
	public boolean isPrimary() {

		return field.isPrimary();
	}
	
	@Override
	public boolean isForeign() {
		
		return field.isForeign();
	}
	@Override
	public boolean isNullable() {

		return field.isNullable();
	}
	public void setNullable(boolean nul) {

		this.column.setNullable(nul);
	}
	@Override
	public String getName() {
		return field.getName();
	}

	@Override
	public void setEnabled(boolean enabled) {
		this.field.setEnabled(enabled);
		this.button.setEnabled(enabled);
		
		 if (field instanceof JComponent) {
	            JComponent jcField = (JComponent) field;
	            if (enabled) {
	                jcField.setForeground(originalForeground); 
	            } else {
	                jcField.setForeground(Color.YELLOW); 
	            }
	        }
		
	}

	@Override
	public boolean isAutoIncrement() {

		return false;
	}
	@Override
	public void setFocused() {
		
	}

	@Override
	public void setForeground() {
	}

}
