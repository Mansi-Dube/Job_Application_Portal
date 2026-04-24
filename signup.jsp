<!--  <html>
<body>

<h2>Sign Up</h2>

<form action="signup" method="post">

Email: <input type="text" name="email"><br><br>
Password: <input type="password" name="password"><br><br>

<input type="submit" value="Register">

</form>

</body>
</html>-->
<!-- --------------------------------------------------------------------------------------------------- -->
<!--  
<!DOCTYPE html>
<html>
<head>
<title>Student Portal Sign Up</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

/* Layout */
body {
    display: flex;
    height: 100vh;
}

/* Left Section */
.left {
    flex: 1;
    background: #eef6fb;
    display: flex;
    justify-content: center;
    align-items: center;
}

.left img {
    width: 80%;
    max-width: 500px;
}

/* Right Section */
.right {
    flex: 1;
    background: #ffffff;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Form Box */
.signup-box {
    width: 350px;
}

.signup-box h2 {
    margin-bottom: 25px;
    color: #333;
}

/* Inputs */
.input-group {
    margin-bottom: 18px;
}

.input-group label {
    font-size: 14px;
    margin-bottom: 5px;
    display: block;
    color: #444;
}

.input-group input {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ddd;
    background: #f7f7f7;
}

.input-group input:focus {
    outline: none;
    border-color: #4CAF50;
    background: #fff;
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 25px;
    background: #4CAF50;
    color: white;
    font-size: 15px;
    cursor: pointer;
}

button:hover {
    background: #388e3c;
}

/* Link */
.login-link {
    margin-top: 15px;
    font-size: 14px;
    text-align: center;
}

.login-link a {
    color: #4CAF50;
    text-decoration: none;
    font-weight: bold;
}

.login-link a:hover {
    text-decoration: underline;
}

/* Responsive */
@media(max-width: 768px) {
    body {
        flex-direction: column;
    }
    .left {
        display: none;
    }
}
</style>

</head>

<body>
<nav>
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="signup.jsp">Signup</a>
</nav>

<div class="left">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Signup Illustration">
</div>


<div class="right">
    <div class="signup-box">
        <h2>Create Account</h2>

        <form action="signup" method="post">

            <div class="input-group">
                <label>Email</label>
                <input type="text" name="email" placeholder="Enter your email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create password" required>
            </div>

            <button type="submit">Register</button>

        </form>

        <div class="login-link">
            Already have an account? <a href="login.jsp">Login</a>
        </div>
    </div>
</div>

</body>
</html> -->
<!DOCTYPE html>
<html>
<head>
<title>Student Portal Sign Up</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Segoe UI", sans-serif;
}

/* Navbar */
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

/* Layout */
body {
    display: flex;
    height: 100vh;
    margin-top: 70px; /* space for navbar */
}

/* Left Section */
.left {
    flex: 1;
    background: #eef6fb;
    display: flex;
    justify-content: center;
    align-items: center;
}

.left img {
    width: 80%;
    max-width: 500px;
}

/* Right Section */
.right {
    flex: 1;
    background: #ffffff;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Form Box */
.signup-box {
    width: 350px;
}

.signup-box h2 {
    margin-bottom: 25px;
    color: #333;
}

/* Inputs */
.input-group {
    margin-bottom: 18px;
}

.input-group label {
    font-size: 14px;
    margin-bottom: 5px;
    display: block;
    color: #444;
}

.input-group input {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #ddd;
    background: #f7f7f7;
}

.input-group input:focus {
    outline: none;
    border-color: #4CAF50;
    background: #fff;
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 25px;
    background: #4CAF50;
    color: white;
    font-size: 15px;
    cursor: pointer;
}

button:hover {
    background: #388e3c;
}

/* Link */
.login-link {
    margin-top: 15px;
    font-size: 14px;
    text-align: center;
}

.login-link a {
    color: #4CAF50;
    text-decoration: none;
    font-weight: bold;
}

.login-link a:hover {
    text-decoration: underline;
}

/* Responsive */
@media(max-width: 768px) {
    body {
        flex-direction: column;
    }
    .left {
        display: none;
    }
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav>
    <div class="logo">Job Application Portal</div>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
    </div>
</nav>

<!-- LEFT IMAGE -->
<div class="left">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">
</div>

<!-- RIGHT FORM -->
<div class="right">
    <div class="signup-box">
        <h2>Create Account</h2>

        <form action="signup" method="post">

            <div class="input-group">
                <label>Email</label>
                <input type="text" name="email" placeholder="Enter your email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create password" required>
            </div>

            <button type="submit">Register</button>

        </form>

        <div class="login-link">
            Already have an account? <a href="login.jsp">Login</a>
        </div>
    </div>
</div>

</body>
</html>
