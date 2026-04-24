

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class Login extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String email = req.getParameter("email");
String password = req.getParameter("password");

try{

	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con =  DriverManager.getConnection("jdbc:mysql://localhost:3306/Studentdb","root","myroot");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM userDatabase WHERE email=? AND password=?");

ps.setString(1, email);
ps.setString(2, password);

ResultSet rs = ps.executeQuery();

if(rs.next()){

    
    HttpSession session = req.getSession();
    session.setAttribute("email", email);

    if(email.equals("admin@edu")){
        resp.sendRedirect("admin.jsp");
    } else {
        resp.sendRedirect("user.jsp");
    }

}
else{
    resp.getWriter().println("Invalid Credentials");
}

}catch(Exception e){
e.printStackTrace();
}
}
}