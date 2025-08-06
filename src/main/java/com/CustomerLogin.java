package com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.cj.protocol.x.SyncFlushDeflaterOutputStream;
@WebServlet("/customerlogin")
public class CustomerLogin extends HttpServlet 
{
	private final static String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
	private final static String select="select * from bank_customer_details where EmailId=? and Pin=?";
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("email");
		int pin = Integer.parseInt(request.getParameter("password"));
		PrintWriter writer =response.getWriter();
		response.setContentType("text/html");
		HttpSession session=request.getSession();
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps = connection.prepareStatement(select);
			ps.setString(1, email);
			ps.setInt(2, pin);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				long acNo=rs.getLong("Account_Number");
				String name=rs.getString("Name");
				double balance=rs.getDouble("Amount");
				long mbNo = rs.getLong("Mobile_Number");
				session.setAttribute("acNo", acNo);
				session.setAttribute("name", name);
				session.setAttribute("balance", balance);
				session.setAttribute("mbNo", mbNo);
				RequestDispatcher dispatcher=request.getRequestDispatcher("customerUI.html");
				dispatcher.include(request, response);
			}
			else {
				writer.println("<center>User Not Found</center>");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		}
	}
}
