package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateCustomerProductDAO 
{
	public int update_record(String pcode,String reqQty)
	{
		int rowCount=0;
		try 
		{
			Connection con=DBConnect.getCon();
			PreparedStatement pstmt=con.prepareStatement("update product set pqty=pqty-? where pcode=?");
			pstmt.setString(1,reqQty);
			pstmt.setString(2, pcode);
			
			rowCount=pstmt.executeUpdate();
			
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
