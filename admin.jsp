<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

body {
    background: #f5f7fb;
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

/* CONTAINER */
.container {
    width: 95%;
    margin: 30px auto;
    overflow-x: auto; /* scroll for large table */
}

/* TABLE */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
}

th, td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background: #4CAF50;
    color: white;
}

/* Resume link */
a {
    color: #2e7d32;
    font-weight: bold;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}

/* Status styling */
.status {
    font-weight: bold;
}

.pending { color: orange; }
.approved { color: green; }
.rejected { color: red; }

/* Logout */
.logout {
    margin-top: 20px;
    text-align: right;
}

.logout a {
    background: #f44336;
    color: white;
    padding: 8px 15px;
    border-radius: 5px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav>
    <div class="logo">Job Application Portal</div>
</nav>

<div class="container">
    <h2>Admin Dashboard </h2>
    <br/><br/>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Address</th>

            <th>10th</th>
            <th>10th Year</th>

            <th>12th</th>
            <th>12th Year</th>

            <th>Grad</th>
            <th>Grad Year</th>

            <th>Certifications</th>
            <th>Resume</th>
            
        </tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/Studentdb","root","myroot");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM ApplicantDetails");

    while(rs.next()){
        String status = rs.getString("status");
        String statusClass = "";

        if(status.equalsIgnoreCase("Approved")) statusClass="approved";
        else if(status.equalsIgnoreCase("Rejected")) statusClass="rejected";
        else statusClass="pending";
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("email")%></td>
    <td><%=rs.getString("phone")%></td>
    <td><%=rs.getString("address")%></td>

    <td><%=rs.getInt("tenth_marks")%></td>
    <td><%=rs.getInt("tenth_year")%></td>

    <td><%=rs.getInt("twelfth_marks")%></td>
    <td><%=rs.getInt("twelfth_year")%></td>

    <td><%=rs.getInt("grad_marks")%></td>
    <td><%=rs.getInt("grad_year")%></td>

    <td><%=rs.getString("certifications")%></td>

    <td>
        <a href="uploads/<%=rs.getString("resume")%>" target="_blank">View</a>
    </td>

   <!--  <td class="status <%=statusClass%>">
        <%=status%>
    </td> -->
</tr>

<%
    }
    con.close();
} catch(Exception e){
%>
<tr>
    <td colspan="14" style="color:red;"><%= e.getMessage() %></td>
</tr>
<%
}
%>

    </table>

    <div class="logout">
        <a href="login.jsp">Logout</a>
    </div>
</div>

</body>
</html>