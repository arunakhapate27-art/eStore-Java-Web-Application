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
import com.dao.BuyProductDAO;
@WebServlet("/buy")
public class BuyProductServlet extends HttpServlet{

	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession();
		if(session==null)
		{
			System.out.println("Session expired!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else 
		{
			String pcode=req.getParameter("pcode");
			ArrayList<ProductBean> al= new BuyProductDAO().buy_product(pcode);
			
	       if(al.size()==0)
	       {
	    	   req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
	       }
	       else 
	       {
	    	   ProductBean pb=null;
	    	   Iterator<ProductBean> i=al.iterator(); 
				while(i.hasNext())
				{
					pb=i.next();
					if(pcode.equals(pb.getPcode()))
					{
						break;
					}
				}
				session.setAttribute("pbean",pb);
				req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
	 	      
	       }
	       
		}
	}
}
