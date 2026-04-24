<%@ page import="java.sql.*" %>
<%
String email = (String)session.getAttribute("email");
%>

<!DOCTYPE html>
<html>
<head>
<title>My Applications</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

/* NAVBAR */
nav {
    width: 100%;
    background: white;
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.logo {
    font-size: 18px;
    font-weight: bold;
    color: #2e7d32;
}

.nav-links a {
    margin-left: 25px;
    text-decoration: none;
    color: #333;
    font-weight: 500;
}

.nav-links a:hover {
    color: #4CAF50;
}

/* PAGE */
body {
    background: #f5f7fb;
}

/* CONTAINER */
.container {
    width: 90%;
    margin: 40px auto;
}

/* CARD */
.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 25px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

/* FIELD */
.field {
    margin-bottom: 10px;
    font-size: 15px;
}

.label {
    font-weight: bold;
    color: #555;
}

/* STATUS */
.status {
    font-weight: bold;
    color: #2e7d32;
}

/* MESSAGE */
.message {
    text-align: center;
    color: red;
    margin-top: 20px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav>
    <div class="logo">Job Application Portal</div>
    <div class="nav-links">
        <a href="user.jsp">Home</a>
        <a href="register.jsp">Apply</a>
        <a href="profile.jsp">My Application</a>
        <a href="faculty.jsp">Contact Us</a>
        <a href="logout.jsp">Logout</a>
    </div>
</nav>

<div class="container">
    <h2>My Applications</h2>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/Studentdb","root","myroot");

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM ApplicantDetails WHERE email=?");

    ps.setString(1, email);
    ResultSet rs = ps.executeQuery();

    boolean found = false;

    while(rs.next()){
        found = true;
%>

    <div class="card">

        <div class="field">
            <span class="label">Name:</span>
            <%=rs.getString("name")%>
        </div>

        <div class="field">
            <span class="label">DOB:</span>
            <%=rs.getString("dob")%>
        </div>

        <div class="field">
            <span class="label">Email:</span>
            <%=rs.getString("email")%>
        </div>

        <div class="field">
            <span class="label">Phone:</span>
            <%=rs.getString("phone")%>
        </div>

        <div class="field">
            <span class="label">Address:</span>
            <%=rs.getString("address")%>
        </div>

        <hr><br>

        <div class="field">
            <span class="label">10th:</span>
            <%=rs.getInt("tenth_marks")%> (%), Year: <%=rs.getInt("tenth_year")%>
        </div>

        <div class="field">
            <span class="label">12th:</span>
            <%=rs.getInt("twelfth_marks")%> (%), Year: <%=rs.getInt("twelfth_year")%>
        </div>

        <div class="field">
            <span class="label">Graduation:</span>
            <%=rs.getInt("grad_marks")%> (%), Year: <%=rs.getInt("grad_year")%>
        </div>

        <hr><br>

        <div class="field">
            <span class="label">Certifications:</span>
            <%=rs.getString("certifications")%>
        </div>

        <div class="field">
            <span class="label">Resume:</span>
            <a href="uploads/<%=rs.getString("resume")%>" target="_blank">View</a>
            <!--  <a href="C:\Users\HP\Desktop\JobApplicationProject"<%=rs.getString("resume")%>" target="_blank">View</a> -->
        </div>

       <!--  <div class="field status">
            Status: <%=rs.getString("status")%>
        </div>
	--> 
    </div>

<%
    }

    if(!found){
%>
        <div class="message">
            No applications found.
        </div>
<%
    }

    con.close();
} catch(Exception e){
%>
    <div class="message">
        <%= e.getMessage() %>
    </div>
<%
}
%>

</div>

</body>
</html>