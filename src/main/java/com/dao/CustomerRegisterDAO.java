package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.CustomerBean;

public class CustomerRegisterDAO 
{
	public int register_customer(CustomerBean cb)
	{
		int rowCount=0;
		try 
		{
			Connection con=DBConnect.getCon();
			PreparedStatement pstmt=con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			pstmt.setString(1, cb.getCuname());
			pstmt.setString(2, cb.getCpword());
			pstmt.setString(3, cb.getCfname());
			pstmt.setString(4, cb.getClname());
			pstmt.setString(5, cb.getCaddr());
			pstmt.setString(6, cb.getCmail());
			pstmt.setString(7, cb.getCphone());
			rowCount=pstmt.executeUpdate();
			
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
	

}
