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
@WebServlet("/statement")
public class Statement extends HttpServlet
{
	private final static String url="jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
	private final static String select="SELECT * FROM transaction where account_number=?";
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession();
		long acNo=(long) session.getAttribute("acNo");
		PrintWriter writer =response.getWriter();
		response.setContentType("text/html");
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps = connection.prepareStatement(select);
			ps.setLong(1, acNo);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				writer.println("<center><table border=1 style=\"width:80vw\"><tr><th>Id</th><th>Transaction Type</th><th>Transaction Date</th><th>Transaction Time</th><th>Balance</th><th>Transaction Amount</th><th>AcNo</th></tr></table></center>");
				int id=rs.getInt(1);
				String type=rs.getString(2);
				Date date=rs.getDate(3);
				Time time=rs.getTime(4);
				double blanace=rs.getDouble(5);
				double amount=rs.getDouble(6);
				long accNo=rs.getLong(7);
				writer.println("<center><table border=1 style=\"width:80vw\"><tr><td>"+id+"</td><td>"+type+"</td><td>"+date+"</td><td>"+time+"</td><td>"+blanace+"</td><td>"+amount+"</td>"
						+ "<td>"+acNo+"</td></tr></table></center>");
			}
			else {
				writer.println("<center>Error</center>");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
