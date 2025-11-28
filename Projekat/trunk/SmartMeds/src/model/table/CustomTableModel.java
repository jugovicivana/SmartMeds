package model.table;

import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.swing.JOptionPane;
import model.StoredProcedures;
import model.tree.TreeElement.Column;
import model.tree.TreeElement.Table;

/**
 * Klasa koja predstavlja model tabele za prilagođeno prikazivanje podataka u tabeli.
 * Klasa CustomTableModel nasljedjuje GeneralTableModel i radi sa podacima iz baze podataka. 
 * Ona omogućava prikazivanje, dodavanje, brisanje i uređivanje redova
 * u tabeli.
 * @author G1
 */

public class CustomTableModel extends GeneralTableModel{
    private static final long serialVersionUID = 1L;
    private StoredProcedures procUtil;
    private Table table;
    private ResultSet resultSet = null;
    
   /**
   * Konstruktor koji kreira CustomTableModel koristeći objekat Table.
     * 
    * @param table Objekat Table koji predstavlja strukturu tabele.
    */
    public CustomTableModel(Table table) {
        this.table = table;
        this.procUtil = new StoredProcedures(table);
        resultSet = procUtil.read();
        setColumns();
        getAllData();
        if(this.data.size() == 0) {
            JOptionPane.showMessageDialog(null, "Nema podataka za prikaz.");
        }
        
    }
    /**
     * Postavlja objekat Table za model.
     * 
     * @param table Objekat Table koji predstavlja strukturu tabele.
     */
    public void setTable(Table table) {
		this.table = table;
	}

    /**
     * Konstruktor koji kreira CustomTableModel koristeći ResultSet.
     * 
     * @param resultSet ResultSet koji sadrži podatke tabele.
     */
	public CustomTableModel(ResultSet resultSet) {
        try {
            ResultSetMetaData rsmd = resultSet.getMetaData();
            this.columns = new ArrayList<>();
            
            Column rowNumberColumn = new Column("Broj reda");
            rowNumberColumn.setSize(5); 
            this.columns.add(rowNumberColumn);
            
            for(int i = 0; i < rsmd.getColumnCount(); i++) {
                Column column = new Column(rsmd.getColumnName(i + 1));
                column.setSize(rsmd.getPrecision(i + 1));
                this.columns.add(column);
            }
            this.data = new ArrayList<>();
            int rowNumber = 1; 
            while(resultSet.next()) {
                List<Object> row = new ArrayList<>();
                row.add(rowNumber++);
                for(int i = 1; i <= columns.size() - 1; i++) {
                    row.add(resultSet.getObject(i));
                }
                this.data.add(row);
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }
	
    /**
     * Default konstruktor koji inicijalizuje CustomTableModel bez podataka.
     */
    public CustomTableModel() {
        this.table = null;
    }

    @Override
    public void getAllData() {
        resultSet = procUtil.read();
        
        try {            
            this.data = new ArrayList<>();
            int rowNumber = 1; 
            while (resultSet.next()) {
                List<Object> row = new ArrayList<>();
                row.add(rowNumber++);
                for(int i = 1; i <= columns.size() - 1; i++) {
                    Object value = resultSet.getObject(i);
                    if (value instanceof Boolean) { 
                        if ((Boolean) value) {
                            row.add("Da");
                        } else {
                            row.add("Ne"); 
                        }
                    } else {
                        row.add(value); 
                    }
                }
                this.data.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * Postavlja kolone u modelu koristeći informacije iz tabele i resultSet.
     */
    private void setColumns() {
        this.columns = new ArrayList<>();
        
        Column rowNumberColumn = new Column("Broj reda");
        rowNumberColumn.setSize(5); 
        this.columns.add(rowNumberColumn);
        
        for(int i = 0; i < table.getAllElements().size(); i++) {
            this.columns.add(((Column) table.getElementAt(i)));
        }
        try {
            ResultSetMetaData rsmd = resultSet.getMetaData();

            for(int i = 0; i < table.getAllElements().size(); i++) {
                this.columns.get(i + 1).setType(rsmd.getColumnClassName(i + 1));
                this.columns.get(i + 1).setSize(rsmd.getPrecision(i + 1));
                this.columns.get(i + 1).setScale(rsmd.getScale(i + 1));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public boolean deleteRowById(Object id) {
        return procUtil.delete(id);  
    }

    @Override
    public boolean addRow(HashMap<String, Object> params) {
        StoredProcedures procUtil = new StoredProcedures(this.table);
        ResultSet resultSet = procUtil.insert(params);
        String odgovor="";        
        try {
        	if(resultSet!=null) {
        	while(resultSet.next()) {
			odgovor=resultSet.getString(1);
			}
			 if(odgovor == null) {
		            return false;
		        }
		        else if(odgovor.equals("Nije odobreno"))
		        {
					JOptionPane.showMessageDialog(null, "Nije odobreno podici lijek u datoj kolicini.");
					return false;
		        }
		        else {
		        this.resultSet = procUtil.read();
		        getAllData();
		}}
        	else return false;
        		} catch (SQLException e) {
			e.printStackTrace();
		}
       
        return true;
    }

    @Override
    public String editRow(HashMap<String, Object> params) {
        return procUtil.update(params);
    }
    
    /** Vraća objekat Table koji predstavlja strukturu tabele.
    * 
    * @return Objekat Table.
    */
    public Table getTable() {
        return this.table;
    }
    
    @Override
    public boolean getRowById(Object id) {
        return false;
    }
}
