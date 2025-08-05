package com.cjc.studentmanagemnt.app.sevice;

import java.util.List;

import com.cjc.studentmanagemnt.app.model.StudentInfo;

public interface StudentService 
{
		void saveStudentInfo( StudentInfo studentInfo);
		
		boolean logincheck(String username, String password);
		public List<StudentInfo>getStudentInfo();
		
		
		List<StudentInfo> deleteStudent(int rollno);
		
		
		 StudentInfo  getStudentInfo( int rollno);
		List<StudentInfo> updateStudentInfo(StudentInfo studentInfo);
}
