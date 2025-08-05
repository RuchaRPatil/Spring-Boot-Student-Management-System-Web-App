package com.cjc.studentmanagemnt.app.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cjc.studentmanagemnt.app.model.StudentInfo;
import com.cjc.studentmanagemnt.app.sevice.StudentService;

@Controller

public class StudentController {
	
	
	@Autowired
	private StudentService studentservice;

	@RequestMapping(value = "/")
	public String logingPage() {
		System.out.println("In Log in page method...");
		return "index";
	}

	@RequestMapping(value = "/reg")
	public String regPage() {
		System.out.println("In regPage method....!!");
		return "register";
	}

	@RequestMapping(value = "/log")
	public String logPage() {
		System.out.println("In regPage method....!!");
		return "login";
	}
	@RequestMapping(value="/register")
	public String registerStudent(@ModelAttribute StudentInfo studentInfo )
	{
		System.out.println("In Controller Method...");
		System.out.println(studentInfo);
		studentservice.saveStudentInfo(studentInfo);
		
		return "index";
		
	}
	@RequestMapping(value="/login" )
	 public String adminlogin(@RequestParam String username, @RequestParam String password, Model model)
	 {
		 
		 System.out.println("In controller Layer");
		 System.out.println(username +"   :  "+password);
		 
		 boolean logincheck = studentservice.logincheck(username, password);
		 if(logincheck)
		 {
			 //login
			 List<StudentInfo>studentinfo = studentservice.getStudentInfo();
			 model.addAttribute("data", studentinfo);
			 
			 return "success"; 
		 }
		 
		 return "index";
		 
	 }
	@RequestMapping(value="/delete")
	public String deleteStudent(@RequestParam int rollno, Model model)
	{
		List <StudentInfo>  stulist = studentservice.deleteStudent(rollno);
		model.addAttribute("data", stulist);
		
		return"success";
	}
	@RequestMapping(value="/edit")
	public String editStudent(@RequestParam int rollno ,Model  model)
	{
		StudentInfo studentInfo =  studentservice.getStudentInfo(rollno);
		model.addAttribute("stu", studentInfo);
		return"edit";
	}
	@RequestMapping(value="/update")
	public String updateStudent(@ModelAttribute StudentInfo studentInfo , Model model)
	{
		
		List<StudentInfo> students =   studentservice.updateStudentInfo(studentInfo);
		model.addAttribute("data", students );
		return"success";
	}
}
