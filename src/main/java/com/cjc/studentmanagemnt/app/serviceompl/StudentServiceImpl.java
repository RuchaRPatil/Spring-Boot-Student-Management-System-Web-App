package com.cjc.studentmanagemnt.app.serviceompl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cjc.studentmanagemnt.app.constants.LogineCredientials;
import com.cjc.studentmanagemnt.app.model.StudentInfo;
import com.cjc.studentmanagemnt.app.repository.StudentRepository;
import com.cjc.studentmanagemnt.app.sevice.StudentService;


@Service
public class StudentServiceImpl  implements StudentService
{
	@Autowired
	private StudentRepository studentrepository;
	@Override
	public void saveStudentInfo(StudentInfo studentInfo)
	{
		 
		System.out.println("In service Layer");
		System.out.println(studentInfo);
		studentrepository.save(studentInfo);
	}
	@Override
	public boolean logincheck(String username, String password) {
		
		if(LogineCredientials.USER.equalsIgnoreCase(username) && LogineCredientials.PASS.equals(password) )
		{
			return true;
		}
		return false;
	}
	@Override
	public List<StudentInfo> getStudentInfo() {
		List<StudentInfo>StudentInfo=(List<com.cjc.studentmanagemnt.app.model.StudentInfo>) studentrepository.findAll();
		return StudentInfo;
	}
	@Override
	public List<StudentInfo> deleteStudent(int rollno) {
		studentrepository.deleteById(rollno);
		return getStudentInfo();
	}
	@Override
	public StudentInfo getStudentInfo(int rollno) {
		StudentInfo studentInfo = studentrepository.findById(rollno).get(); 
		return studentInfo;
	}
	@Override
	public List<StudentInfo> updateStudentInfo(StudentInfo studentInfo) {
		studentrepository.save(studentInfo);
		return getStudentInfo();
	}
	
	
	 
}
