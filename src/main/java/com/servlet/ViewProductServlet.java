package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.ViewProductDAO;

@SuppressWarnings("serial")
@WebServlet("/view1")
public class ViewProductServlet extends HttpServlet
{
   protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
   {
	   HttpSession session=req.getSession(false);
	   
		if(session==null)
		{
			System.out.println("Session Expired");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
			
		}else {
			ViewProductDAO obj=new ViewProductDAO();
			ArrayList<ProductBean> al =obj.view_Product();
			session.setAttribute("list", al);
			req.getRequestDispatcher("ViewProduct.jsp").forward(req, res);
		}
   }
}
