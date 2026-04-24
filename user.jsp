
<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

/* BACKGROUND */
body {
    height: 100vh;
background: url('data:image/jpeg;base64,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') no-repeat center center/cover;
}
.overlay {
    position: absolute;
    width: 100%;
    height: 100%;
    background: rgba(255,255,255,0.58);
}
/* BACKGROUND */
/*<!--body {
    height: 100vh;
    background: url('bg.jpg') no-repeat center center/cover;
}


.overlay {
    position: absolute;
    width: 100%;
    height: 100%;
    background: rgba(255,255,255,0.85);
} */

/* NAVBAR */
nav {
    width: 100%;
    background: white;
    padding: 15px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    position: relative;
    z-index: 2;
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

/* CONTENT */
.container {
    position: relative;
    z-index: 2;
    text-align: center;
    margin-top: 80px;
}

.container h2 {
    font-size: 32px;
    color: #333;
}

.container p {
    color: #666;
    margin-top: 10px;
}

/* CARDS */
.cards {
    display: flex;
    justify-content: center;
    gap: 30px;
    margin-top: 50px;
}

.card {
    width: 180px;
    padding: 20px;
    background: white;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    cursor: pointer;
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
}

.card h3 {
    margin-top: 10px;
    color: #333;
}

/* Responsive */
@media(max-width: 768px) {
    .cards {
        flex-direction: column;
        align-items: center;
    }
}
</style>

</head>

<body>

<div class="overlay"></div>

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

<!-- MAIN CONTENT -->
<div class="container">
    <h2>Welcome to Job Application Portal</h2>
   

    <div class="cards">

        <div class="card" onclick="location.href='register.jsp'">
            <h3>Apply</h3>
        </div>

        <div class="card" onclick="location.href='profile.jsp'">
            <h3>My Application</h3>
        </div>

        <div class="card" onclick="location.href='faculty.jsp'">
            <h3>Contact Us</h3>
        </div>

    </div>
</div>

</body>
</html>












<!-- <html>
<head>
<title>User Dashboard</title>

<style>
body {
  background-image: url('bg.jpg');
  background-size: cover;
}
nav a {
  margin: 10px;
  text-decoration: none;
  font-weight: bold;
}
</style>

</head>
<body>

<nav>
  <a href="user.jsp">Home</a>
  <a href="profile.jsp">Profile</a>
  <a href="register.jsp">Add Details</a>
  <a href="faculty.jsp">Faculty</a>
  <a href="logout.jsp">Logout</a>
</nav>

<h2>Welcome User</h2>

</body>
</html>
-->