package model;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HashMap;
 
import javax.swing.JOptionPane;
 
import com.microsoft.sqlserver.jdbc.SQLServerResultSet;
 
import dbManipulation.DbManipulation;
import model.tree.TreeElement.Column;
import model.tree.TreeElement.Table;;
 
/**
 * Klasa StoredProcedures je klasa koja služi za rad sa razlicitim stored procedurama.
 *@author G1
 */
public class StoredProcedures {
 
	private Connection connection;
	private Table table;

	/**
	 * Konstruktor za inicijalizaciju pomocne klase za rad sa procedurama.
	 * @param table Tabela za koju je potrebno ucitati procedure.
	 */
	public StoredProcedures(Table table) {
		this.connection = DbManipulation.dbManipulations.get(0).getConnection();
		this.table = table;
	}
	/**
	 * Metoda za poziv Retrieve stored procedure.
	 * @return ResultSet
	 */
	public ResultSet read() {
		return read(table.getRetrieveSProc());
	}
	public ResultSet read(String procedure) {
		try {
			CallableStatement callableStatement = getCallableStatement(procedure);
			if(procedure.equals("{call udsp_RetrieveNabavkaLijeka(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			else if(procedure.equals("{call udsp_RetrieveProdaja(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			else if(procedure.equals("{call udsp_RetrieveStavkaNabavkeIzCentralnogSkladista(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			else if(procedure.equals("{call udsp_RetrieveLijekoviOstalihPoslovnica(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			else if(procedure.equals("{call udsp_RetrieveLijekUPoslovnici(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			else if(procedure.equals("{call udsp_RetrieveStavkaNabavkeIzPoslovnice(?)}")||procedure.equals("{call udsp_RetrieveStavkaMaloprodaje(?)}")
					|| procedure.equals("{call udsp_RetrieveStavkaVeleprodaje(?)}"))
			{
				callableStatement.setObject(1, LoginModel.userId);
				return callableStatement.executeQuery();
			}
			
				
			return getCallableStatement(procedure).executeQuery();
		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
	}

	/**
	 * Metoda na osnovu proslijedjenog identifikatora poziva Delete stored proceduru.
	 * @param id identifikator reda koji se uklanja
	 * @return true ako je red uspjesno uklonjen, u suprotnom false
	 */
	public boolean delete(Object id) {
		CallableStatement callableStatement = getCallableStatement(table.getDeleteSProc());
		
		if(LoginModel.accessLevel==3 && table.getName().equals("Nabavka lijeka"))
		{
			callableStatement = getCallableStatement("{call udsp_DeleteNabavkaLijekaUPoslovnicu(?,?)}");
		}
		try {
			callableStatement.setObject(1, id);
			callableStatement.setObject(2, LoginModel.userId);
			callableStatement.execute();
			return true;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	/**
	 * Metoda za pozivanje Update stored procedure.
	 * 
	 * @param params podaci za update u formi HashMape gdje je kljuc ime kolone.
	 * @return true ako je update uspjesan, u suprotnom false
	 */
	public String update(HashMap<String, Object> params) {
		CallableStatement callableStatement = getCallableStatement(table.getUpdateSProc());
		
		
		if(LoginModel.accessLevel==3 && table.getName().equals("Nabavka lijeka"))
		{
			callableStatement = getCallableStatement("{call udsp_UpdateNabavkaLijekaUPoslovnicu(?,?,?,?,?,?,?,?,?)}");
		}
		
		for(int i=0; i<table.getAllElements().size(); i++) {
			Column col = (Column) table.getElementAt(i);
			try {
				callableStatement.setObject(1+i, params.get(col.getName()));
			} catch (SQLException e) {
				e.printStackTrace();
				return "false";
			}
		}
		try {
			callableStatement.setObject(table.getAllElements().size()+1, LoginModel.userId);
		} catch (SQLException e1) {
			e1.printStackTrace();
		}
		try {
			callableStatement.execute();
		} catch (SQLException e) {
			e.printStackTrace();
			return "false";
		}
		return "true";
	
	}
	/**
	 * Metoda za poziv Insert stored procedure.
	 * 
	 * @param params parametri za insert u formi HashMape gdje kljuc predstavlja ime kolone
	 * @return ResultSet koji predstavlja novi red u tabeli
	 */
	public ResultSet insert(HashMap<String, Object> params) {
		Boolean hasAuto=false;
		CallableStatement callableStatement = getCallableStatement(table.getCreateSProc());
		int inc = 1;
		for(int i=0; i<table.getAllElements().size(); i++) {
			Column col = (Column) table.getElementAt(i);
			if(col.getAutoIncrement() && i == 0) {
				inc = 0;
				hasAuto=true;
			}
			else {
				try {
					callableStatement.setObject(i + inc, params.get(col.getName()));

				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		try {
			if(!hasAuto)
				callableStatement.setObject(table.getAllElements().size()+1, LoginModel.userId);
			else
			callableStatement.setObject(table.getAllElements().size(), LoginModel.userId);
		} catch (SQLException e1) {
			e1.printStackTrace();
		}
		try {
			return callableStatement.executeQuery();
		} catch (SQLException e) { 
			e.printStackTrace();
			return null;
		}
	}
	
	/**
	 * Metoda koja na osnovu stringa koji sadrzi naziv stored procedure priprema poziv procedure.
	 * @param procedure naziv stored procedure
	 * @return CallableStatement za datu proceduru
	 */
	private CallableStatement getCallableStatement(String procedure) {
		if(procedure == null || procedure.length() == 0) {
			JOptionPane.showMessageDialog(null, "Ne postoji trazena procedura.");
			return null;
		}
		try {
			return connection.prepareCall(procedure, SQLServerResultSet.TYPE_SCROLL_INSENSITIVE, SQLServerResultSet.CONCUR_READ_ONLY);
		} catch (SQLException e) {
			JOptionPane.showMessageDialog(null, "Greska pri komunikaciji sa bazom podataka.");
			return null;
		}
	}
}