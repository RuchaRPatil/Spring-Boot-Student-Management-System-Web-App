package com.cjc.studentmanagemnt.app.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.cjc.studentmanagemnt.app.model.StudentInfo;

@Repository
public interface StudentRepository extends CrudRepository<StudentInfo, Integer>
{
	

}
