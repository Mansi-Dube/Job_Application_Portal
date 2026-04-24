<!DOCTYPE html>
<html>
<head>
<title>Job Application Form</title>

<style>
<link rel="stylesheet" href="css/userStyle.css">

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}


nav {
    width: 100%;
    background: white;
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    position: fixed;
    top: 0;
    z-index: 100;
}

.logo {
    font-size: 18px;
    font-weight: bold;
    color: #2e7d32;
}

.nav-links a {
    margin-left: 20px;
    text-decoration: none;
    color: #333;
    font-weight: 500;
}

.nav-links a:hover {
    color: #4CAF50;
}


body {
    background: linear-gradient(to right, #e8f5e9, #f1f8e9);
}


.main {
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding-top: 100px;
    padding-bottom: 40px;
}

.container {
    background: white;
    padding: 30px 40px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    width: 500px;
}

h2 {
    text-align: center;
    color: #2e7d32;
    margin-bottom: 20px;
}

h3 {
    margin-top: 15px;
    color: #388e3c;
}

.form-group {
    margin-bottom: 12px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
}

input, textarea {
    width: 100%;
    padding: 8px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

textarea {
    resize: none;
    height: 70px;
}

button {
    width: 100%;
    padding: 10px;
    background-color: #4CAF50;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #388e3c;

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

<!-- FORM -->
<div class="main">
    <div class="container">
        <h2>Job Application Form</h2>

        <!-- IMPORTANT: enctype for file upload -->
        <form action="StudDetails" method="post" enctype="multipart/form-data">

            <!-- PERSONAL DETAILS -->
            <h3>Personal Details</h3>

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <input type="date" name="dob" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="form-group">
                <label>Contact Number</label>
                <input type="text" name="phone" required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <textarea name="address" required></textarea>
            </div>

            <!-- EDUCATIONAL DETAILS -->
            <h3>Educational Details</h3>

            <div class="form-group">
                <label>10th Marks</label>
                <input type="number" name="tenthMarks" required>
            </div>

            <div class="form-group">
                <label>10th Year of Passing</label>
                <input type="number" name="tenthYear" required>
            </div>

            <div class="form-group">
                <label>12th Marks</label>
                <input type="number" name="twelfthMarks" required>
            </div>

            <div class="form-group">
                <label>12th Year of Passing</label>
                <input type="number" name="twelfthYear" required>
            </div>

            <div class="form-group">
                <label>Graduation Marks</label>
                <input type="number" name="gradMarks" required>
            </div>

            <div class="form-group">
                <label>Graduation Year of Passing</label>
                <input type="number" name="gradYear" required>
            </div>

            <!-- CERTIFICATIONS -->
            <h3>Certifications & Achievements</h3>

            <div class="form-group">
                <textarea name="certifications" placeholder="Enter your certifications and achievements"></textarea>
            </div>

            <!-- RESUME -->
            <h3>Upload Resume</h3>

            <div class="form-group">
                <input type="file" name="resume" accept=".pdf,.doc,.docx" required>
            </div>

            <!-- SUBMIT -->
            <button type="submit">Apply</button>

        </form>
    </div>
</div>

</body>
</html>



<!-- <!DOCTYPE html>
<html>
<head>
<title>Student Details Form</title>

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
    position: fixed;
    top: 0;
    z-index: 100;
}

.logo {
    font-size: 18px;
    font-weight: bold;
    color: #2e7d32;
}

.nav-links a {
    margin-left: 20px;
    text-decoration: none;
    color: #333;
    font-weight: 500;
}

.nav-links a:hover {
    color: #4CAF50;
}

/* BODY */
body {
    background: linear-gradient(to right, #e8f5e9, #f1f8e9);
}

/* CENTER FORM */
.main {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    padding-top: 80px; /* space for navbar */
}

.container {
    background: white;
    padding: 30px 40px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    width: 400px;
}

h2 {
    text-align: center;
    color: #2e7d32;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
}

input {
    width: 100%;
    padding: 8px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

input:focus {
    outline: none;
    border-color: #4CAF50;
}

button {
    width: 100%;
    padding: 10px;
    background-color: #4CAF50;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #388e3c;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<!-- <nav>
    <div class="logo">Student Management Portal</div>
    <div class="nav-links">
        <a href="user.jsp">Home</a>
        <a href="profile.jsp">My Profile</a>
        <a href="register.jsp">Update</a>
        <a href="faculty.jsp">Faculty</a>
        <a href="logout.jsp">Logout</a>
    </div>
</nav>


<div class="main">
    <div class="container">
        <h2>Student Details Form</h2>

        <form action="studDetails" method="post">

            <div class="form-group">
                <label>Roll Number</label>
                <input type="number" name="rollno" required>
            </div>

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="form-group">
                <label>Year</label>
                <input type="text" name="year" required>
            </div>

            <div class="form-group">
                <label>Branch</label>
                <input type="text" name="branch" required>
            </div>

            <div class="form-group">
                <label>Email ID</label>
                <input type="email" name="email" required>
            </div>

            <div class="form-group">
                <label>Contact Number</label>
                <input type="text" name="phone" required>
            </div>

            <div class="form-group">
                <label>Marks</label>
                <input type="number" name="marks" required>
            </div>

            <button type="submit">Submit</button>

        </form>
    </div>
</div>

</body>
</html>
-->

<!-- ---------------------------------------------------------------- -->

<!--<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
		<form action="studDetails" method="post">
		Roll Number: <input type="text" name="rollno"/><br/>
		Name: <input type="text" name="name"/><br/>
		Year<input type="text" name="year"/><br/>
		Branch: <input type="text" name="branch"/><br/>
		Email ID: <input type="text" name="email"/><br/>
		Contact Number: <input type="text" name="phone"/><br/>
		Marks: <input type="text" name="marks"/><br/>
		<input type="submit" value="Insert"/>
		</form>
		
</body>
</html>
-->

<!-- ----------------------------------------------------- -->
<!-- 
<!DOCTYPE html>
<html>
<head>
<title>Student Details Form</title>

<style>
body {
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(to right, #e8f5e9, #f1f8e9);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    background: white;
    padding: 30px 40px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    width: 400px;
}

h2 {
    text-align: center;
    color: #2e7d32;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 15px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
}

input {
    width: 100%;
    padding: 8px;
    border-radius: 5px;
    border: 1px solid #ccc;
    font-size: 14px;
}

input:focus {
    outline: none;
    border-color: #4CAF50;
}

button {
    width: 100%;
    padding: 10px;
    background-color: #4CAF50;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background-color: #388e3c;
}
</style>

</head>

<body>

<div class="container">
    <h2>Student Details Form</h2>

    <form action="studDetails" method="post">

        <div class="form-group">
            <label>Roll Number</label>
            <input type="number" name="rollno" required>
        </div>

        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="form-group">
            <label>Year</label>
            <input type="text" name="year" required>
        </div>

        <div class="form-group">
            <label>Branch</label>
            <input type="text" name="branch" required>
        </div>

        <div class="form-group">
            <label>Email ID</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Contact Number</label>
            <input type="text" name="phone" required>
        </div>

        <div class="form-group">
            <label>Marks</label>
            <input type="number" name="marks" required>
        </div>

        <button type="submit">Submit</button>

    </form>
</div>

</body>
</html>  -->
