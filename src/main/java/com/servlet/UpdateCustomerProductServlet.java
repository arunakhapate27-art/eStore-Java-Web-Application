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
import com.dao.UpdateCustomerProductDAO;

@WebServlet("/update2")

public class UpdateCustomerProductServlet extends HttpServlet 
{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);	
		if(session==null)
		{
			System.out.println("Sesson expired!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else 
		{
			String pcode=req.getParameter("pcode");
			String reqty=req.getParameter("reqno");
			ProductBean pb=null;
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("list");
			Iterator<ProductBean> i=al.iterator(); 
			while(i.hasNext())
			{
				pb=i.next();
				if(pcode.equals(pb.getPcode()))
				{
					al.remove(pb);
					break;
				}
			}
			int rowCount=new UpdateCustomerProductDAO().update_record(pcode, reqty);
			if(rowCount>0)
			{
				session.setAttribute("pbean",pb);
				req.setAttribute("msg", "Your order placed Successfully!!");
				req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
			}
		}
	}

}
