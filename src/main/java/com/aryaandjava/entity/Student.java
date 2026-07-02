package com.aryaandjava.entity;
import jakarta.persistence.Entity;
import lombok.Data;
import jakarta.persistence.Id;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;

@Entity(name = "Course_Enrolled_Students")
@Data
public class Student {
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Integer id;
	private String name;
	private String course;
	private String gender;
	private String[] timings;
	private String email;
	private String mobileno;
	private String  address;
	private Double courseFees;
}
