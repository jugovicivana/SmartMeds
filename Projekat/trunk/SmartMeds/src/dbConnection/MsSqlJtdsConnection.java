package dbConnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;


import dbType.DatabaseType;

public class MsSqlJtdsConnection extends DbConnection {

	@Override
	public Connection GetConnection(String address, String port, String dbName, String user, String password) {
		
		this.type = DatabaseType.MsSQL_JTDS;
		this.address = address.trim();
		this.port = port.trim();
		this.dbName = dbName.trim();
		
		if(this.port != null) {
			this.fullAddress = this.address + ":" + this.port;
		}
		else {
			this.fullAddress = this.address;
		}
		
		this.url = "jdbc:jtds:sqlserver://"+ this.fullAddress +"/";
		this.url += dbName.trim();
		if(!isConnectionOpen())
		{
			try
			{
				Properties properties = new Properties();
				properties.put("user", this.user);
				properties.put("password", this.password);
				properties.put("charset", "UTF-8");

				conn = DriverManager.getConnection(this.url, properties);

				return conn;
			}
			catch (SQLException e)
			{
				ErrorHandlerMethod(null, e.getMessage());
			}
			
			return null;
		}
		
		return conn;
	}
	 
}
