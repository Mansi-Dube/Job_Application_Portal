

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/signup")
public class Signup extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String email = req.getParameter("email");
String password = req.getParameter("password");

try{
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con =  DriverManager.getConnection("jdbc:mysql://localhost:3306/Studentdb","root","myroot");

// check if user already exists
PreparedStatement check = con.prepareStatement(
"SELECT * FROM userDatabase WHERE email=?");

check.setString(1, email);
ResultSet rs = check.executeQuery();

if(rs.next()){
    resp.getWriter().println("User already exists!");
}
else{
    PreparedStatement ps = con.prepareStatement(
    "INSERT INTO userDatabase VALUES (?,?)");

    ps.setString(1, email);
    ps.setString(2, password);

    ps.executeUpdate();

    resp.setContentType("text/html");
    PrintWriter out = resp.getWriter();

    out.println("<script type='text/javascript'>");
    out.println("alert('Successfully Registered');");
    out.println("location='user.jsp';");
    out.println("</script>");
}
//else{
//    PreparedStatement ps = con.prepareStatement(
//    "INSERT INTO userDatabase VALUES (?,?)");
//
//    ps.setString(1, email);
//    ps.setString(2, password);
//
//    ps.executeUpdate();
//
//    resp.getWriter().println("Registration Successful!");
//}

}catch(Exception e){
e.printStackTrace();
}
}
}