

<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Faculty Details</title>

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

.container {
    width: 90%;
    margin: 40px auto;
}

/* Heading */
h2 {
    margin-bottom: 20px;
    color: #333;
}

/* TABLE */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

th {
    background: #4CAF50;
    color: white;
    padding: 12px;
    text-align: left;
}

td {
    padding: 12px;
    border-bottom: 1px solid #eee;
}

tr:hover {
    background: #f9f9f9;
}

/* Responsive */
@media(max-width: 768px) {
    .container {
        width: 95%;
    }
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav>
    <div class="logo">Job Application Portal</div>
    <div class="nav-links">
        <a href="user.jsp">Home</a>
        <a href="profile.jsp">Apply</a>
        <a href="register.jsp">My Application</a>
        <a href="faculty.jsp">Contact Us</a>
        <a href="logout.jsp">Logout</a>
    </div>
</nav>

<!-- CONTENT -->
<div class="container">
    <h2>Contact Us</h2>

    <table>
        <tr>
            <th>Name</th>
            <th>Role</th>
            <th>Email</th>
            <th>Contact</th>
        </tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/Studentdb","root","myroot");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM Faculty");

    while(rs.next()){
%>
        <tr>
            <td><%=rs.getString("name")%></td>
            <td><%=rs.getString("role")%></td>
            <td><%=rs.getString("email")%></td>
            <td><%=rs.getString("phone")%></td>
        </tr>
<%
    }
    con.close();
} catch(Exception e){
%>
    <tr>
        <td colspan="4" style="color:red;"><%= e.getMessage() %></td>
    </tr>
<%
}
%>

    </table>
</div>

</body>
</html>