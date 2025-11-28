package model.table.columns;
/**
 * Klasa koja predstavlja model kolone tabele. Klasa TableColumnModel se koristi za opisivanje karakteristika kolone u tabeli, 
 * ukljucujuci ime kolone, naziv kolone u bazi podataka, da li je kolona primarni kljuc
 * i da li je kolona automatski inkrementirana.
 * @author G1
 */
public class TableColumnModel {

	private String columnName = null;
	private String dbColumnName = null;
	private boolean isPK = false;
	private boolean isAutoIncrement = false;
	public String getColumnName() {
		return columnName;
	}
	public String getDbColumnName() {
		return dbColumnName;
	}
	public boolean isPK() {
		return isPK;
	}
	public boolean isAutoIncrement() {
		return isAutoIncrement;
	}
	
	public TableColumnModel(String columnName, String dbColumnName, boolean isPK, boolean isAutoIncrement) {
		super();
		this.columnName = columnName;
		this.dbColumnName = dbColumnName;
		this.isPK = isPK;
		this.isAutoIncrement = isAutoIncrement;
	}
	
	
}
