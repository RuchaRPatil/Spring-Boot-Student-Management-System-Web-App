<%@page import="com.cjc.studentmanagemnt.app.model.StudentInfo"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	
	<%  StudentInfo studentInfo = (StudentInfo) request.getAttribute("stu"); %>
	
			<marquee behavior="alternate" scrollamount="40px"style="background-color:aqua;">
        <h1 style="font-size: 50px;color:fuchsia; ;">Welcome To Edit details Page</h1>
    </marquee>

    <div align="center">
	
        <form action="update " method="post">
		<input type="hidden" name="rollno" value="<%= studentInfo.getRollno() %>">
		<input type="hidden" name ="gender" value="<%= studentInfo.getGender() %>">
            <table border="1px">

                <tr>
                    <td>
                        <label>FirstName</label>
                    </td>
                    <td>
                        <input type="text" name="firstname" value =" <%= studentInfo.getFirstname() %>">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>LastName</label>
                    </td>
                    <td>
                        <input type="text" name="lastname" value = "<%= studentInfo.getLastname() %>" >
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>DateOfBirth</label>
                    </td>
                    <td>
                        <input type="date" name="dob" value="<%= studentInfo.getDob() %>" >
                    </td>
                </tr>

                

                
                <tr>
                    <td>
                        <label>email Id :</label>
                    </td>
                    <td>
                        <input type="email" name="emailId" value = "<%= studentInfo.getEmailId() %>" pattern="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$" title="Invalide Email Id">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Password</label>
                    </td>
                    <td>
                        <input type="password" name="password" value="<%= studentInfo.getPassword() %>" title="Must contain at least one number and one uppercase and one lowercase letter, and at least 8 or more characters">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Mobile No</label>
                    </td>
                    <td>
                        <input type="tel" name="mobileno" value = "<%= studentInfo.getMobileno() %>" pattern="[7-9]{1}[0-9]{9}">
                    </td>
                </tr>

                <tr>
                    <td>
                        <label>Address :</label>
                    </td>
                    <td>
                        <textarea rows="3" colum="5" name="address" value = "<%= studentInfo.getAddress()  %>" ></textarea>
                    </td>
                </tr>
               
            </table>

            <input style="background-color: darkgreen;color: aliceblue;height: 35px;width: 125px;" type="reset">

            <input style="background-color: darkgreen;color: aliceblue;height: 35px;width: 125px;" type="submit">


        </form>
    </div>
		
</body>
</html>