package dbManipulation;

import java.sql.Connection;

import javax.swing.JOptionPane;

import dbType.DatabaseType;

public class DbPreparedCall {

	DbManipulation dbManipulation = null;
	Connection connection = null;
	
	public DbPreparedCall() {
		
		dbManipulation = DbManipulation.createConnection();
		connection = dbManipulation.getConnection();
		
		JOptionPane.showMessageDialog(null, "Connection is open: " + dbManipulation.getDbConnection().isConnectionOpen(), "Information", 1);
		connection = null;
		dbManipulation.closeConnection();		
		
		JOptionPane.showMessageDialog(null, "Connection is open: " + dbManipulation.getDbConnection().isConnectionOpen(), "Information", 1);
	}
}
