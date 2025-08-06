package com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/balance")
public class AccountBalance extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession();
		long acNo=(long)session.getAttribute("acNo");
		String name=(String) session.getAttribute("name");
		double balance=(double) session.getAttribute("balance");
		PrintWriter writer =response.getWriter();
		response.setContentType("text/html");
		writer.println("<center><h1>Account Number:</h1><h2>"+acNo+"</h2><br><h1>Account Holder Name:</h1><h2>"+name+"</h2><br><h1>Account Balance:</h1><h2>"+balance+"</h2></center>");
	}
}
