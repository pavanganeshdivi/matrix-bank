package com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/closeaccount")
public class closeAccount extends HttpServlet 
{
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String url = "jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
		String delete = "delete from bank_customer_details where Pan_Number=?";
		HttpSession session = request.getSession();
		String pan=(String)session.getAttribute("pan");
		PrintWriter writer = response.getWriter();
		response.setContentType("text/html");
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps=connection.prepareStatement(delete);
			ps.setString(1, pan);
			int result = ps.executeUpdate();
			if (result>0) {
				writer.println("<h1>ACCOUNT DELETED</h1>");
			} else {
				writer.println("<h1>ACCOUNT NOT DELETED</h1>");
			}			
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
