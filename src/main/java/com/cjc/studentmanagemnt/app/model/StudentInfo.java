package com.cjc.studentmanagemnt.app.model;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="Student_Info")
public class StudentInfo
{
	
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name="Student_Rollno")
	private int rollno;
	
	@Column(name="First_Name")
	private String firstname;
	
	@Column(name="Last_Name")
	private String lastname;
	
	@Column(name="Date_Of_Birth")
	private String dob;
	
	@Column(name="Gender")
	private String gender;
	
	@Column(name="Email_Id")
	private String emailId;
	
	@Column(name="Password")
	private String password;
	
	@Column(name="Mobile_no")
	private String mobileno;
	
	@Column(name="Address")
	private String address;

	public int getRollno() {
		return rollno;
	}

	public void setRollno(int rollno) {
		this.rollno = rollno;
	}

	public String getFirstname() {
		return firstname;
	}

	public void setFirstname(String firstname) {
		this.firstname = firstname;
	}

	public String getLastname() {
		return lastname;
	}

	public void setLastname(String lastname) {
		this.lastname = lastname;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getEmailId() {
		return emailId;
	}

	public void setEmailId(String emailId) {
		this.emailId = emailId;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getMobileno() {
		return mobileno;
	}

	public void setMobileno(String mobileno) {
		this.mobileno = mobileno;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	@Override
	public String toString() {
		return "StudentInfo [rollno=" + rollno + ", firstname=" + firstname + ", lastname=" + lastname + ", dob=" + dob
				+ ", gender=" + gender + ", emailId=" + emailId + ", password=" + password + ", mobileno=" + mobileno
				+ ", address=" + address + ", getRollno()=" + getRollno() + ", getFirstname()=" + getFirstname()
				+ ", getLastname()=" + getLastname() + ", getDob()=" + getDob() + ", getGender()=" + getGender()
				+ ", getEmailId()=" + getEmailId() + ", getPassword()=" + getPassword() + ", getMobileno()="
				+ getMobileno() + ", getAddress()=" + getAddress() + ", getClass()=" + getClass() + ", hashCode()="
				+ hashCode() + ", toString()=" + super.toString() + "]";
	}

	
	}
	
	
	
	
	
	
	
	
	
	


