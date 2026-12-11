package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.AdminBean;

public class AdminLoginDAO 
{
	AdminBean abean=null;
  public AdminBean check_Login(String username,String pwd)
  {
	  try
	  {
		 
		 Connection con=DBConnect.getCon();
		 PreparedStatement pstmt=con.prepareStatement("select * from admin where a_uname=? and a_pword=?");
		 pstmt.setString(1, username);
		 pstmt.setString(2, pwd);
		 ResultSet rs=pstmt.executeQuery();
		 if(rs.next())
		 {
			 abean=new AdminBean();
			 abean.setA_uname(rs.getString(1));
			 abean.setA_pword(rs.getString(2));
			 abean.setA_fname(rs.getString(3));
			 abean.setA_lname(rs.getString(4));
			 abean.setA_addr(rs.getString(5));
			 abean.setA_mid(rs.getString(6));
			 abean.setA_phno(rs.getString(7)); 
		 }
	  }
	  catch(Exception e)
	  {
		  e.printStackTrace();
	  }
	  return abean;
  }

}
