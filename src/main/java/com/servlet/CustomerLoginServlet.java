package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CustomerLoginDAO;
@WebServlet("/clogin")

public class CustomerLoginServlet extends HttpServlet
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		CustomerLoginDAO obj=new CustomerLoginDAO();
		CustomerBean cb=obj.check_login(req.getParameter("cusername"), req.getParameter("cpassword"));
		if(cb==null)
		{
			req.getRequestDispatcher("CustomerRegister.html").forward(req, res);
		   
		}else 
		{
			    HttpSession session=req.getSession();
			    session.setAttribute("CustomerBean", cb);
			    req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
		}
	}
}
