package com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/pendingrequests")
public class PendingRequests extends HttpServlet
{	
	public int randomAcNum() {
		Random random= new Random();
		int rn=random.nextInt(10000000);
		if(rn<1000000)
			rn+=1000000;
		return rn;
	}
	public int randomPin() {
		Random random= new Random();
		int rn=random.nextInt(10000);
		if(rn<1000)
			rn+=1000;
		return rn;
	}
	public String randomIfsc() {
		Random random= new Random();
		int rn=random.nextInt(5);
		String [] ifsc = {"MTRX4568","MTRX7456","MTRX6574","MTRX2134","MTRX1478"};
		return ifsc[rn];
	}
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String url = "jdbc:mysql://localhost:3306/bankmanagementsystem?user=root&password=root";
		String insert = "update bank_customer_details set Account_Number=? , Pin=? , Ifsc=? ,Status=? where Pan_Number=?";
		PendingRequests pr = new PendingRequests();
		HttpSession session = request.getSession();
		String pan=(String)session.getAttribute("pan");
		PrintWriter writer = response.getWriter();
		response.setContentType("text/html");
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps=connection.prepareStatement(insert);
			ps.setLong(1, pr.randomAcNum());
			ps.setInt(2, pr.randomPin());
			ps.setString(3, pr.randomIfsc());
			ps.setString(4, "Accepted");
			ps.setString(5, pan);
			int result = ps.executeUpdate();
			if (result>0) {
				writer.println("<h1>ACCOUNT CREATED</h1>");
			} else {
				writer.println("<h1>ACCOUNT NOT CREATED</h1>");
			}			
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
