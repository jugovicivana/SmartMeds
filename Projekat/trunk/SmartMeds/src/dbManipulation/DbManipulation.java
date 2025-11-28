package dbManipulation;

import java.sql.Connection;
import java.util.List;
import java.util.Vector;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpression;
import javax.xml.xpath.XPathFactory;

import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import dbConnection.DbConnection;
import dbConnection.MsSqlJdbcConnection;
import dbConnection.MsSqlJtdsConnection;
import dbType.DatabaseType;
import model.tree.TreeElement;

/**
 * Klasa DbManipulation pruža metode za manipulaciju konekcijama sa bazama podataka.
 * 
 * Ova klasa omogucava uspostavljanje i zatvaranje konekcija sa razlicitim tipovima baza podataka
 * koristeci konfiguraciju ucitanu iz XML fajla. 
 */

public class DbManipulation {

	public static List<DbManipulation> dbManipulations = new Vector<>();
	private DbConnection dbConnection = null;
	 static Document document = null;
	
	static XPathExpression xPathExpression = null;
	
	static XPath xPath = null;
	
	public DbConnection getDbConnection() {
		return dbConnection;
	}
	
	private DbManipulation(DatabaseType databaseType, String address, String port, String dbName, String user, String password ) {
	
		switch (databaseType) {
		case MsSQL_JDBC:
			dbConnection = new MsSqlJdbcConnection();
			break;
		case MsSQL_JTDS:
			dbConnection = new MsSqlJtdsConnection();
			break;
		default:
			break;
		}
		dbConnection.GetConnection(address, port, dbName, user, password);
	}

	public static DbManipulation createConnection()
	{
		try {
			DocumentBuilderFactory documentBuilderFactory = DocumentBuilderFactory.newDefaultInstance();
			DocumentBuilder builder = documentBuilderFactory.newDocumentBuilder();
			
			document = builder.parse("xml/proba.xml");
			
			XPathFactory xPathFactory = XPathFactory.newInstance();
			xPath = xPathFactory.newXPath();
			
			Node connection = (Node) xPath.compile("/*/connection").evaluate(document, XPathConstants.NODE);
			
			String dbType = connection.getAttributes().getNamedItem("database_type").getNodeValue();
			String address = connection.getAttributes().getNamedItem("address").getNodeValue();
			String port = connection.getAttributes().getNamedItem("port").getNodeValue();
			String dbName = connection.getAttributes().getNamedItem("database").getNodeValue();
			String user = connection.getAttributes().getNamedItem("username").getNodeValue();
			String password = connection.getAttributes().getNamedItem("password").getNodeValue();
			
			DatabaseType type = null;
			
			if(DatabaseType.MsSQL_JDBC.toString().equals(dbType + "_JDBC")) type = DatabaseType.MsSQL_JDBC;
			
			if(!(dbManipulations.size() > 0))
			{
				DbManipulation dbManipulation = new DbManipulation(type, address, port, dbName, user, password);
				dbManipulations.add(dbManipulation);
				
				return dbManipulation;
			}
			else {
				for (DbManipulation dbManipulation : dbManipulations) {
					if(dbManipulation.dataExists(type, address, port, dbName, user, password))
					{
						if(dbManipulation.isConnectionValid(5)) {
							return dbManipulation;
						}
						else {
							dbManipulation.closeConnection();
							
							DbManipulation manipulation = new DbManipulation(type, address, port, dbName, user, password);
							dbManipulations.add(manipulation);
							
							return manipulation;
						}
					}
					else {
						DbManipulation manipulation = new DbManipulation(type, address, port, dbName, user, password);
						dbManipulations.add(manipulation);
						
						return manipulation;
					}
				}
			}				
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	
	
	private boolean dataExists(DatabaseType type, String address, String port, String dbName, String user, String password) {
		if(dbConnection.getType().equals(type) 
				&& dbConnection.getAddress() == address
				&& dbConnection.getPort() == port
				&& dbConnection.getUser() == user
				&& dbConnection.getPassword() == password)
		{
			return true;
		}
		return false;
	} 
	
	private boolean isConnectionValid(int timeout){		
		if(dbConnection.isConnectionOpen()) {
			return dbConnection.isConnectionValid(timeout);
		}
		return false;
	}
	
	public void closeConnection() {
		int index = dbManipulations.indexOf(this);
		if(dbManipulations.size() > 0 && index != -1)
		{
			dbConnection = dbManipulations.get(index).getDbConnection();
		}
		if(dbConnection != null)
		{
			dbConnection.closeConnection();
			
			if(index != -1)
			{
				dbManipulations.remove(index);
			}
		}
	}
	public Connection getConnection() {
		
		if(dbConnection != null)
		{
			return dbConnection.getConn();
		}
		return null;
	}
	
	public String getDbName() {
		return dbConnection.getDbName();
	}
}
