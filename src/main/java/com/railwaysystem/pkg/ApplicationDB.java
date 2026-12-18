package com.railwaysystem.pkg;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.io.InputStream;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.concurrent.atomic.AtomicBoolean;

public class ApplicationDB {
	
	public ApplicationDB(){
		
	}

	public Connection getConnection(){
		
		//Check if environment variables are set for MySQL
		String connectionUrl = System.getenv("RAIL_DB_URL");
		String username = System.getenv("RAIL_DB_USER");
		String password = System.getenv("RAIL_DB_PASSWORD");
		
		if (connectionUrl != null && username != null && password != null) {
			//Use MySQL connection
			Connection connection = null;
			
			try {
				Class.forName("com.mysql.cj.jdbc.Driver").newInstance();
			} catch (InstantiationException e) {
				e.printStackTrace();
			} catch (IllegalAccessException e) {
				e.printStackTrace();
			} catch (ClassNotFoundException e) {
				e.printStackTrace();
			}
			try {
				connection = DriverManager.getConnection(connectionUrl, username, password);
			} catch (SQLException e) {
				e.printStackTrace();
			}
			
			return connection;
		} else {
			//Use embedded H2 database
			Connection connection = null;
			
			try {
				Class.forName("org.h2.Driver").newInstance();
			} catch (InstantiationException e) {
				e.printStackTrace();
			} catch (IllegalAccessException e) {
				e.printStackTrace();
			} catch (ClassNotFoundException e) {
				e.printStackTrace();
			}
			
			try {
				connection = DriverManager.getConnection("jdbc:h2:mem:railway;MODE=MySQL;DB_CLOSE_DELAY=-1;DATABASE_TO_UPPER=FALSE;CASE_INSENSITIVE_IDENTIFIERS=TRUE", "sa", "");
				
				//Initialize database with schema if not already done
				synchronized (ApplicationDB.class) {
					if (!schemaInitialized.get()) {
						initializeDatabase(connection);
						schemaInitialized.set(true);
					}
				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			
			return connection;
		}
	}
	
	private static final AtomicBoolean schemaInitialized = new AtomicBoolean(false);
	
	private void initializeDatabase(Connection connection) {
		try {
			InputStream is = getClass().getClassLoader().getResourceAsStream("schema-h2.sql");
			if (is == null) {
				throw new RuntimeException("Could not find schema-h2.sql on classpath");
			}
			
			BufferedReader reader = new BufferedReader(new InputStreamReader(is));
			StringBuilder sb = new StringBuilder();
			String line;
			while ((line = reader.readLine()) != null) {
				sb.append(line).append("\n");
				if (line.trim().endsWith(";")) {
					String sql = sb.toString().trim();
					try (Statement stmt = connection.createStatement()) {
						stmt.execute(sql);
					} catch (SQLException e) {
						System.err.println("Failed to execute statement: " + sql);
						e.printStackTrace(System.err);
					}
					sb.setLength(0);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	public void closeConnection(Connection connection){
		try {
			connection.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public static void main(String[] args) {
		ApplicationDB dao = new ApplicationDB();
		Connection connection = dao.getConnection();
		
		System.out.println(connection);		
		dao.closeConnection(connection);
	}
}
