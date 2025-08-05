<%@page import="java.util.List"%>
<%@page import="com.cjc.studentmanagemnt.app.model.StudentInfo"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
	<script type="text/javascript">
	function deleteData()
	{
		
		alert('Are you sure to delete data??');
		document.myform.action="delete";
		document.myform.submit();
		
		
	}
	function editData()
	{
		alert('Are you sure to edit data??');
		document.myform.action="edit";
		document.myform.submit();
	}
	</script>
	

</head>
<body>
	<h1 style= " background-color: lime;font-style: italic;color: purple;">Welcome to Success Page</h1>
	<% List <StudentInfo> studentinfo =  (List <StudentInfo>) request.getAttribute("data"); %>>

	<form name="myform">
		<table align ="center" border="2px">
	<thead>
			<tr>
			<td>Select</td>
				<th>ROLLNO</th>
				<th>FIRST NAME</th>
				<th>LAST NAME</th>
				<th>DATE OF BIRTH</th>
				<th>GENDER</th>
				<th>EMAIL ID</th>
				<th>PASSWORD</th>
				<th>MOBILENO</th>
				<th>ADDRESS</th>			
			</tr> 
	
	</thead>
	
	<tbody>
		<% 		for(StudentInfo stu : studentinfo)
					{ %> 
						<tr>
							<td><input type="radio" name="rollno" value="<%= stu.getRollno() %>"></td>
							<td>  <%= stu.getRollno() %></td>
							<td>  <%= stu.getFirstname() %></td>
							<td>  <%= stu.getLastname() %></td>
							<td>  <%= stu.getDob() %></td>
							<td>  <%= stu.getGender()  %></td>
							<td>  <%= stu.getEmailId() %></td>
							<td>  <%= stu.getPassword()  %></td>
							<td>  <%= stu.getMobileno() %></td>
							<td>  <%= stu.getAddress() %></td>
							
						</tr>
					
					<%} %>		
	</tbody>				
				</tr>
			</tfoot>

	</table>
	<div align="center">
		<button style="background-color: red; color: white;" onclick="deleteData()">Delete</button>&nbsp;&nbsp;&nbsp;
		<button style="background-color:green; ; color: black;" onclick="editData()">Edit</button>
					
	
	</div>
						
					
</form>
</body>
</html>