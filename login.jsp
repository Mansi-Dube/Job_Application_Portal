<!-- <html>
<body>

<h2>Login</h2>

<form action="login" method="post">
Email: <input type="text" name="email"><br><br>
Password: <input type="password" name="password"><br><br>

<input type="submit" value="Login">
</form>

<br>
<a href="signup.jsp">New User? Sign Up</a>

</body>
</html> -->
<!-- ------------------------------------------------------------------------------------- -->
<!--  
<!DOCTYPE html>
<html>
<head>
<title>Student Portal Login</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    height: 100vh;
    background: url('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBHQn2UiPTMFT_VRpR7zwMt204pBkihvCYCg&s') no-repeat center center/cover;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Overlay for better readability */
.overlay {
    background: rgba(0, 0, 0, 0.5);
    position: absolute;
    width: 100%;
    height: 100%;
}

/* Login Box */
.login-container {
    position: relative;
    background: rgba(255, 255, 255, 0.95);
    padding: 30px 40px;
    border-radius: 10px;
    width: 350px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.3);
    text-align: center;
    z-index: 2;
}

.login-container h2 {
    margin-bottom: 20px;
    color: #2e7d32;
}

/* Input fields */
.input-group {
    margin-bottom: 15px;
    text-align: left;
}

.input-group label {
    font-weight: bold;
    font-size: 14px;
}

.input-group input {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

.input-group input:focus {
    border-color: #4CAF50;
    outline: none;
}

/* Button */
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

/* Signup link */
.signup {
    margin-top: 15px;
    font-size: 14px;
}

.signup a {
    color: #2e7d32;
    text-decoration: none;
    font-weight: bold;
}

.signup a:hover {
    text-decoration: underline;
}

</style>
</head>

<body>

<div class="overlay"></div>

<div class="login-container">
    <h2>Student Login</h2>

    <form action="login" method="post">
        
        <div class="input-group">
            <label>Email</label>
            <input type="text" name="email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit">Login</button>
    </form>

    <div class="signup">
        New User? <a href="signup.jsp">Sign Up</a>
    </div>
</div>

</body>
</html>-->

<!--  
<!DOCTYPE html>
<html>
<head>
<title>Student Portal Login</title>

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

/* Left Section (Image) */
.left {
    flex: 1;
    background: #eaf3fb;
    display: flex;
    justify-content: center;
    align-items: center;
}

.left img {
    width: 80%;
    max-width: 500px;
}

/* Right Section (Form) */
.right {
    flex: 1;
    background: #ffffff;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Form Box */
.login-box {
    width: 350px;
}

.login-box h2 {
    margin-bottom: 25px;
    color: #333;
}

/* Input fields */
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
    margin-top: 10px;
}

button:hover {
    background: #388e3c;
}

/* Link */
.signup {
    margin-top: 15px;
    font-size: 14px;
    text-align: center;
}

.signup a {
    color: #4CAF50;
    text-decoration: none;
    font-weight: bold;
}

.signup a:hover {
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
<!-- LEFT IMAGE 
<div class="left">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png" alt="Student Illustration">
</div>

<!-- RIGHT LOGIN FORM 
<div class="right">
    <div class="login-box">
        <h2>Login</h2>

        <form action="login" method="post">

            <div class="input-group">
                <label>Email</label>
                <input type="text" name="email" placeholder="Enter your email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>

            <button type="submit">Login</button>

        </form>

        <div class="signup">
            New User? <a href="signup.jsp">Sign Up</a>
        </div>
    </div>
</div>

</body>
</html>
-->

<!DOCTYPE html>
<html>
<head>
<title>Student Portal Login</title>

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

/* Layout */
body {
    display: flex;
    height: 100vh;
    margin-top: 70px; /* space for navbar */
}

/* Left Section */
.left {
    flex: 1;
    background: #eaf3fb;
    display: flex;
    justify-content: center;
    align-items: center;
}

.left img {
    width: 80%;
    max-width: 450px;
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
.login-box {
    width: 350px;
}

.login-box h2 {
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
    margin-top: 10px;
}

button:hover {
    background: #388e3c;
}

/* Signup link */
.signup {
    margin-top: 15px;
    font-size: 14px;
    text-align: center;
}

.signup a {
    color: #4CAF50;
    text-decoration: none;
    font-weight: bold;
}

.signup a:hover {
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
        <a href="signup.jsp">Signup</a>
    </div>
</nav>

<!-- LEFT IMAGE -->
<div class="left">
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png">
</div>

<!-- RIGHT FORM -->
<div class="right">
    <div class="login-box">
        <h2>Login</h2>

        <form action="login" method="post">

            <div class="input-group">
                <label>Email</label>
                <input type="text" name="email" placeholder="Enter your email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>

            <button type="submit">Login</button>

        </form>

        <div class="signup">
            New User? <a href="signup.jsp">Sign Up</a>
        </div>
    </div>
</div>

</body>
</html>