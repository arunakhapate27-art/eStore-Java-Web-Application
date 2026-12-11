package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;



import com.dao.DeleteProductDAO;
@WebServlet("/delete")

public class DeleteProductServlet extends HttpServlet
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession();
		if(session==null)
		{
			System.out.println("Session expired");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else {
			String pcode=req.getParameter("pcode");
			
			
			int rowCount=new DeleteProductDAO().delete_product(pcode);
			if(rowCount>0)
			{
				req.setAttribute("data", "Products Deleted!!");
				req.getRequestDispatcher("DeleteProduct.jsp").forward(req, res);
			}
			
		}
	}

}
