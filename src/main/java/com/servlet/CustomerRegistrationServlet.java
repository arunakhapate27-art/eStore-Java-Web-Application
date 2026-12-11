package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.CustomerBean;
import com.dao.CustomerRegisterDAO;
@WebServlet("/reg")

public class CustomerRegistrationServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		CustomerBean cb=new CustomerBean();
		cb.setCuname(req.getParameter("cname"));
		cb.setCpword(req.getParameter("cpwd"));
		cb.setCfname(req.getParameter("cfname"));
		cb.setClname(req.getParameter("clname"));
		cb.setCaddr(req.getParameter("caddr"));
		cb.setCmail(req.getParameter("cmail"));
		cb.setCphone(req.getParameter("cphone"));
		
		int rowCount=new CustomerRegisterDAO().register_customer(cb);
		if(rowCount==0)
		{
			throw new RuntimeException("Failed to register!!");
		}else 
		{
			  
			  req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		
	}

}
