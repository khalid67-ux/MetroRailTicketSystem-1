package com.metrorail;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/AdminLoginServlet")

public class AdminLoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String email = request.getParameter("email");
String password = request.getParameter("password");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/metrorail","root","khalid");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM admin WHERE email=? AND password=?");

ps.setString(1,email);
ps.setString(2,password);

ResultSet rs = ps.executeQuery();

if(rs.next()){

HttpSession session = request.getSession();
session.setAttribute("admin", email);

response.sendRedirect("admin.jsp");

}else{

response.getWriter().println("Invalid Admin Login");

}

}catch(Exception e){

e.printStackTrace();

}

}
}