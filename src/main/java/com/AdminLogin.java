package com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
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

@WebServlet("/adminlogin")
public class AdminLogin extends HttpServlet 
{
	private final static String url = "jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
	private final static String select = "select * from admin_details where Email_Id=? and Password=?";
	private final static String select_customers = "select * from bank_customer_details";
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		PrintWriter writer=response.getWriter();
		response.setContentType("text/html");
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps = connection.prepareStatement(select);
			ps.setString(1, email);
			ps.setString(2, password);
			ResultSet resultSet=ps.executeQuery();
			if(resultSet.next()) {
				ps=connection.prepareStatement(select_customers);
				ResultSet rs=ps.executeQuery();
				writer.println("<center><table border=1 style=\"width:80vw\"><tr><th>Id</th><th>Name</th><th>Email</th><th>Mobile</th><th>Aadhar</th><th>Pan</th><th>AcNo</th><th>Pin</th><th>DOB</th><th>Address</th><th>Amount</th><th>Age</th><th>Gender</th><th>Status</th></tr></table></center>");
				while(rs.next()) {
					int id=rs.getInt(1);
					String name=rs.getString(2);
					String emailId=rs.getString(3);
					long mobile=rs.getLong(4);
					long aadhar=rs.getLong(5);
					String pan=rs.getString(6);
					long acNo=rs.getLong(7);
					int pin=rs.getInt(8);
					Date dob=rs.getDate(9);
					String add=rs.getString(10);
					double amount=rs.getDouble(11);
					int age=rs.getInt(12);
					String gen=rs.getString(13);
					String status=rs.getString(14);
					writer.println("<center><table border=1 style=\"width:80vw\"><tr><td>"+id+"</td><td>"+name+"</td><td>"+emailId+"</td><td>"+mobile+"</td><td>"+aadhar+"</td><td>"+pan+"</td>"
							+ "<td>"+acNo+"</td><td>"+pin+"</td><td>"+dob+"</td><td>"+add+"</td><td>"+amount+"</td><td>"+age+"</td><td>"+gen+"</td><td>"+status+"</td></tr></table></center>");
				};
			}
			else {
				writer.println("<center>Invalid Credentials</center>");
				RequestDispatcher dispatcher = request.getRequestDispatcher("adminLogin.html");
				dispatcher.include(request, response);
			}			
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
