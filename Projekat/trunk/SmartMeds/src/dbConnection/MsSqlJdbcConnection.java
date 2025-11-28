package dbConnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

import dbType.DatabaseType;

public class MsSqlJdbcConnection extends DbConnection {

	@Override
	public Connection GetConnection(String address, String port, String dbName, String user, String password) {
		
		this.address = address.trim();
		this.dbName = dbName.trim();
		this.port = port.trim();
		this.type = DatabaseType.MsSQL_JDBC;
		
		if(this.port != null) {
			this.fullAddress = this.address + ":" + this.port; 
		}
		else {
			this.fullAddress = this.address;
		}
		
		this.url = "jdbc:sqlserver://"+this.fullAddress+";";
		
		if(!isConnectionOpen())
		{
			this.user = user.trim();
			this.password = password.trim();
			
			try {
				Properties properties = new Properties();
				
				properties.put("databaseName", this.dbName);
				properties.put("user", this.user);
				properties.put("password", this.password);
				properties.put("trustServerCertificate", "true");
				properties.put("integratedSecurty", "false");
				
				conn = DriverManager.getConnection(url, properties);
				
				return conn;
			}
			catch (Exception e) {
				ErrorHandlerMethod(null, e.getMessage());				
			}
			
			return null;
			
		}
		
		return conn;
	}

}
