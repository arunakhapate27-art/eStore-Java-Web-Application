package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.AddProductDAO;

@SuppressWarnings("serial")
@WebServlet("/add")
public class AddProductServlet extends HttpServlet
{
	
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		try {
			HttpSession session=req.getSession(false);
			if(session==null)
			{
				System.out.println("Session Expired");
				req.getRequestDispatcher("AdminLogin.html").forward(req, res);
				
			}else {
				ProductBean pbean=new ProductBean();
				pbean.setPcode(req.getParameter("pcode"));
				pbean.setPname(req.getParameter("pname"));
				pbean.setPcompany(req.getParameter("pcompany"));
				pbean.setPprice(req.getParameter("pprice"));
				pbean.setPqty(req.getParameter("pqty"));
				
				AddProductDAO obj=new AddProductDAO();
				int rowCount=obj.add_product(pbean);
				if(rowCount>0)
				{
					
					session.setAttribute("msg", "Product Added Successfully!!!");
					
					
					//req.setAttribute("msg", "Product Added Successfully");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
				}
				else 
				{
					
					session.setAttribute("msg", "Product not added!!");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, res);
				}
			}
		}
		catch(Exception e)
		{
			req.setAttribute("msg", "Duplicate Id's are NOT allowed");
			req.getRequestDispatcher("Error.jsp").forward(req, res);
		}
	}

}
