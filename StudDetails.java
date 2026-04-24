
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/StudDetails")
@MultipartConfig
public class StudDetails extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // TEXT DATA
        String name = req.getParameter("name");
        String dob = req.getParameter("dob");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        int tenthMarks = Integer.parseInt(req.getParameter("tenthMarks"));
        int tenthYear = Integer.parseInt(req.getParameter("tenthYear"));

        int twelfthMarks = Integer.parseInt(req.getParameter("twelfthMarks"));
        int twelfthYear = Integer.parseInt(req.getParameter("twelfthYear"));

        int gradMarks = Integer.parseInt(req.getParameter("gradMarks"));
        int gradYear = Integer.parseInt(req.getParameter("gradYear"));

        String certifications = req.getParameter("certifications");

        // FILE UPLOAD
        Part filePart = req.getPart("resume");
        //String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        //String uploadPath = "C:\\ProjectResume";
        String uploadPath = getServletContext().getRealPath("/uploads");
        String fileName =     	    Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        
        //String uploadPath = getServletContext().getRealPath("/uploads");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String filePath = uploadPath + File.separator + fileName;

        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, Paths.get(filePath));
        }

        
//        Part filePart = req.getPart("resume");
//
//        String uploadPath = getServletContext().getRealPath("/uploads");
//
//        String fileName = System.currentTimeMillis() + "_" +
//                Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
//
//        File uploadDir = new File(uploadPath);
//        if (!uploadDir.exists()) uploadDir.mkdir();
//
//        String filePath = uploadPath + File.separator + fileName;
//
//        try (InputStream fileContent = filePart.getInputStream()) {
//            Files.copy(fileContent, Paths.get(filePath),
//                    java.nio.file.StandardCopyOption.REPLACE_EXISTING);
//        }
//        System.out.println("Saved file at: " + filePath);
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/Studentdb", "root", "myroot");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO ApplicantDetails(name, dob, email, phone, address, tenth_marks, tenth_year, twelfth_marks, twelfth_year, grad_marks, grad_year, certifications, resume, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");

            ps.setString(1, name);
            ps.setString(2, dob);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setString(5, address);
            ps.setInt(6, tenthMarks);
            ps.setInt(7, tenthYear);
            ps.setInt(8, twelfthMarks);
            ps.setInt(9, twelfthYear);
            ps.setInt(10, gradMarks);
            ps.setInt(11, gradYear);
            ps.setString(12, certifications);
            ps.setString(13, fileName);
            ps.setString(14, "Pending");

            int count = ps.executeUpdate();

            if (count > 0) {
                resp.setContentType("text/html");
                resp.getWriter().println("<script>alert('Application Submitted Successfully');location='user.jsp';</script>");
            } else {
                resp.getWriter().println("<script>alert('Failed');location='apply.jsp';</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("<script>alert('Error: " + e.getMessage() + "');</script>");
        }
    }
}











//import java.io.IOException;
//import java.io.PrintWriter;
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//@WebServlet("/studDetails")
//public class StudDetails extends HttpServlet
//{
//	@Override
//	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
//	{
//		PrintWriter out = resp.getWriter();
//		
//		int myrollno = Integer.parseInt( req.getParameter("rollno"));
//		String myname = req.getParameter("name");
//		int  myyear = Integer.parseInt( req.getParameter("year"));
//		String mybranch = req.getParameter("branch");
//		String myemail = req.getParameter("email"); 
//		String myphone = req.getParameter("phone");
//		int mymarks = Integer.parseInt( req.getParameter("marks"));
//		
//		
//	
//		
//		try
//		{
//			Class.forName("com.mysql.cj.jdbc.Driver");
//			Connection con =  DriverManager.getConnection("jdbc:mysql://localhost:3306/Studentdb","root","myroot");
//			PreparedStatement ps = con.prepareStatement("INSERT INTO Student_Details VALUES (?, ?, ?, ?, ?, ?, ?)");
//			ps.setInt(1, myrollno);
//			ps.setString(2, myname);
//			ps.setInt(3, myyear);
//			ps.setString(4, mybranch);
//			ps.setString(5, myemail);
//			ps.setString(6, myphone);
//			ps.setInt(7, mymarks);
//						
//			int count = ps.executeUpdate();
//			
////			if(count>0)
////			{
////				resp.setContentType("text/html");
////				out.print("<h3 style='color:green''>Details entered successfully</h3>");
////				RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
////				rd.include(req,resp);
////			}
//			
//			if(count > 0)
//			{
//			    resp.setContentType("text/html");
//			    
//			    out.println("<script type='text/javascript'>");
//			    out.println("alert('Details entered successfully');");
//			    out.println("location='user.jsp';");
//			    out.println("</script>");
//			}
//			
//			else
//			{
//				resp.setContentType("text/html");
//				out.print("<h3 style='color:red''>Failed</h3>");
//				resp.sendRedirect("register.jsp");
//				RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
//				rd.include(req,resp);
//			}
//		}
//		catch(Exception e)
//		{
//			e.printStackTrace();
//			resp.setContentType("text/html");
//			out.print("<h3 style='color:red''>"+e.getMessage()+"</h3>");
//			RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
//			rd.include(req,resp);
//		}
//	}
//}
//











//
//import java.sql.Connection;
//import java.sql.DriverManager;
//import java.sql.PreparedStatement;
//
//public class StudDetails {

//	public static void main(String[] args) throws Exception
//	{
//		int roll_no = 3;
//		String name = "Hon Su";
//		int  year = 4;
//		String branch = "CE";
//		String email = "hon@edu";
//		String phone = "333333333";
//		int marks = 75;
//				
//		
//		Class.forName("com.mysql.cj.jdbc.Driver");
//		Connection con =  DriverManager.getConnection("jdbc:mysql://localhost:3306/Studentdb","root","myroot");
//		
//		PreparedStatement ps = con.prepareStatement("INSERT INTO Student_Details VALUES (?, ?, ?, ?, ?, ?, ?)");
//		ps.setInt(1, roll_no);
//		ps.setString(2, name);
//		ps.setInt(3, year);
//		ps.setString(4, branch);
//		ps.setString(5, email);
//		ps.setString(6, phone);
//		ps.setInt(7, marks);
//
//		
//		int i = ps.executeUpdate();
//		
//		if(i>0)
//			System.out.println("Successfuly inserted");
//		else
//			System.out.println("Insertion Failed");
//	}
//}


//roll-name-dob-branch-email-phone-marks




















