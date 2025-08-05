<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

  <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Form</title>
</head>
<body>
    <marquee behavior="alternate" scrollamount="40px"style="background-color: aqua; ;">
        <h1 style="font-size: 50px;color:orange; ;">Welcome To Login Page</h1>
    </marquee>

    <div align="center">

        <form action="login" method="post">

            <label>UserName</label>&nbsp;<input type="text" name="username" placeholder="Enter username here"><br><br>

            <label>Password</label>&nbsp;<input type="password" name="password" placeholder="Enter password here"><br><br>

            <input style="background-color: darkblue;color: aliceblue;height: 35px;width: 125px;" type="submit">



        </form>
    </div>
</body>
</html>