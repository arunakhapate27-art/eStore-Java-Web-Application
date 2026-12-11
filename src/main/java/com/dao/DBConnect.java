package com.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect 
{
	static Connection con=null;
	private DBConnect() {}//restricting the user for creating the object by creating the private constructor
	
  static 
  {
	  try 
	  {
		Class.forName(DBInfo.driver);
		con=DriverManager.getConnection(DBInfo.dbUrl,DBInfo.dbUname,DBInfo.dbUpwd);
		System.out.println("Database Connected!!");
	  }
	  catch(Exception e)
	  {
		 e.printStackTrace(); 
	  }
  }
  public static Connection getCon()
  {
	  return con;
  }

}
