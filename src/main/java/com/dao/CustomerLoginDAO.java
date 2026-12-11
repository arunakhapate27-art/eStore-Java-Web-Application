package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.CustomerBean;

public class CustomerLoginDAO 
{
	public CustomerBean check_login(String uname,String pwd)
	{
		CustomerBean cb=null;
		try 
		{
			Connection con=DBConnect.getCon();
			PreparedStatement pstmt=con.prepareStatement("select * from customer where cuname=? and cpword=?");
			pstmt.setString(1, uname);
			pstmt.setString(2, pwd);
			ResultSet rs=pstmt.executeQuery();
			if(rs.next())
			{
				cb=new CustomerBean();
				cb.setCuname(rs.getString(1));
				cb.setCpword(rs.getString(2));
				cb.setCfname(rs.getString(3));
				cb.setClname(rs.getString(4));
				cb.setCaddr(rs.getString(5));
				cb.setCmail(rs.getString(6));
				cb.setCphone(rs.getString(7));
				
			}
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		return cb;
	}

}
