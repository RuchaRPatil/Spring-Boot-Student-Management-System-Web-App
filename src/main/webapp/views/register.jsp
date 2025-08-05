<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Form</title>
</head>
<body>
    <marquee behavior="alternate" scrollamount="40px"style="background-color:aqua;">
        <h1 style="font-size: 50px;color:fuchsia; ;"> Carsss with their major detailss..</h1>
    </marquee>

    <div align="center">

        <form action="register" method="post">

            <table border="1px">

                <tr>
                    <td>
                        <label>FirstName</label>
                    </td>
                    <td>
                        <input type="text" name="firstname" placeholder="Enter firstname here">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>LastName</label>
                    </td>
                    <td>
                        <input type="text" name="lastname" placeholder="Enter lastname here">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>DateOfBirth</label>
                    </td>
                    <td>
                        <input type="date" name="dob" max="2022-01-01" min="1980-01-01">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Select Gender :</label>
                    </td>
                    <td>
                        <input type="radio" name="gender" value="Male">Male
                        <input type="radio" name="gender" value="FeMale">FeMale
                        <input type="radio" name="gender" value="Custom">Custom
                    </td>
                </tr>

                
                <tr>
                    <td>
                        <label>email Id :</label>
                    </td>
                    <td>
                        <input type="email" name="emailId" placeholder="Enter Email Id here" pattern="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$" title="Invalide Email Id">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Password</label>
                    </td>
                    <td>
                        <input type="password" name="password" placeholder="Enter password here" title="Must contain at least one number and one uppercase and one lowercase letter, and at least 8 or more characters">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Mobile No</label>
                    </td>
                    <td>
                        <input type="tel" name="mobileno" placeholder="Enter mobno here" pattern="[7-9]{1}[0-9]{9}">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Address :</label>
                    </td>
                    <td>
                        <textarea rows="3" colum="5" name="address"></textarea>
                    </td>
                </tr>
               
            </table>

            <input style="background-color: darkgreen;color: aliceblue;height: 35px;width: 125px;" type="reset">

            <input style="background-color: darkgreen;color: aliceblue;height: 35px;width: 125px;" type="submit">


        </form>
    </div>


    
</body>
</html>