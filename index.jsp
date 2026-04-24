<!DOCTYPE html>
<html>
<head>
<title>Home - Student Portal</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

body {
    height: 100vh;
    background: linear-gradient(to right, #eef5fb, #f8fbff);
}

/* Navbar */
nav {
    display: flex;
    justify-content: space-between;
    padding: 15px 30px;
    background: white;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.logo {
    font-weight: bold;
    font-size: 18px;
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

/* Main Content */
.container {
    text-align: center;
    margin-top: 80px;
}

.container h1 {
    font-size: 32px;
    color: #333;
}

.container p {
    color: #666;
    margin-top: 10px;
}

/* Cards */
.cards {
    display: flex;
    justify-content: center;
    margin-top: 50px;
    gap: 30px;
}

.card {
    width: 180px;
    padding: 20px;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    transition: 0.3s;
    cursor: pointer;
}

.card:hover {
    transform: translateY(-5px);
}

/* Card Images */
.card img {
    width: 80px;
    margin-bottom: 10px;
}

/* Card Text */
.card h3 {
    color: #333;
}

/* Background Illustration */
.bg-image {
    position: absolute;
    bottom: 0;
    left: 0;
    width: 300px;
    opacity: 0.3;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav>
    <div class="logo">Job Application Portal</div>
    
</nav>

<!-- MAIN CONTENT -->
<div class="container">
    <h1>Welcome to Job Application Portal</h1>
    <p>Apply for Jobs efficiently and easily</p>

    <div class="cards">

		<div class="card" onclick="location.href='index.jsp'">
            <img src="https://cdn-icons-png.flaticon.com/512/1946/1946436.png">
            <h3>Home</h3>
        </div>
        
        <div class="card" onclick="location.href='login.jsp'">
            <img src="https://cdn-icons-png.flaticon.com/512/747/747376.png">
            <h3>Login</h3>
        </div>

        <div class="card" onclick="location.href='signup.jsp'">
            <img src="https://cdn-icons-png.flaticon.com/512/2922/2922510.png">
            <h3>Signup</h3>
        </div>

        

    </div>
</div>

<!-- BACKGROUND IMAGE (like your example) -->
<img class="bg-image" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">

</body>
</html>









<!--  <html>
<head>
<title>Home</title>

<style>
body {
    font-family: Arial;
    text-align: center;
    background-color: #f5f5f5;
}

nav {
    background-color: #333;
    padding: 10px;
}

nav a {
    color: white;
    margin: 15px;
    text-decoration: none;
    font-weight: bold;
}

h1 {
    margin-top: 100px;
}
</style>

</head>

<body>

<nav>
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="signup.jsp">Signup</a>
</nav>

<h1>Welcome to Student Management System</h1>
<p>Manage student details easily</p>

</body>
</html>-->

