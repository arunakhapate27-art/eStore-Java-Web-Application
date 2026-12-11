package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.ProductBean;

public class AddProductDAO 
{
   public int add_product(ProductBean pbean)throws Exception
   {
	  int rowCount =0;
	   try 
	   {
		  Connection con=DBConnect.getCon();
		  PreparedStatement pstmt =con.prepareStatement("insert into product values(?,?,?,?,?)");
		  pstmt.setString(1, pbean.getPcode());
		  pstmt.setString(2, pbean.getPname());
		  pstmt.setString(3, pbean.getPcompany());
		  pstmt.setString(4, pbean.getPprice());
		  pstmt.setString(5, pbean.getPqty());
		  rowCount=pstmt.executeUpdate();
		   
	   }
	   catch(Exception e)
	   {
		   throw e;  
	 }
	 return rowCount;  
   }
}
