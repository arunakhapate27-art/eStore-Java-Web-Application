package com.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.UpdateProductDAO;
@SuppressWarnings("serial")
@WebServlet("/update")
public class UpdateProductServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		
		HttpSession session=req.getSession(false);
		
		if(session==null) {
			System.out.println("Session expired");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else 
		{
			String pcode=req.getParameter("pcode");
			ProductBean pb=null;
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("list");
			Iterator<ProductBean> i=al.iterator(); 
			while(i.hasNext())
			{
				pb=i.next();
				if(pcode.equals(pb.getPcode()))
				{
					break;
				}
			}
			pb.setPprice(req.getParameter("price"));
			pb.setPqty(req.getParameter("qty"));
			
			int rowCount=new UpdateProductDAO().update_product(pb);
			if(rowCount>0)
			{
				req.setAttribute("data", "Products Updated!!");
				req.getRequestDispatcher("UpdateProduct.jsp").forward(req, res);
			}
			
		}
	}
	
}
