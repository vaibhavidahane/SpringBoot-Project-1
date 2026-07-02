package com.aryaandjava.service;
import com.aryaandjava.repository.StudentRepository;
import com.aryaandjava.entity.Student;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.Optional;
import com.aryaandjava.entity.StudentDto;

import java.util.Arrays;
import java.util.List;
import java.util.ArrayList;


@Service
public class StudentService {

	@Autowired
StudentRepository repository;

	
	public List<StudentDto> getAllStudents()
	{
		List<Student> students = repository.findAll();
		
		List<StudentDto> dtos = new ArrayList<>();
		for(Student student:students)
		{
			StudentDto updatedStudent = new StudentDto();
			
			updatedStudent.setId(student.getId());
			updatedStudent.setAddress(student.getAddress());
			updatedStudent.setCourse(student.getCourse());
			updatedStudent.setCourseFees(student.getCourseFees());
			updatedStudent.setEmail(student.getEmail());
			updatedStudent.setGender(student.getGender());
			updatedStudent.setMobileno(student.getMobileno());
			updatedStudent.setName(student.getName());
			updatedStudent.setTimings(Arrays.toString(student.getTimings()));
	
			dtos.add(updatedStudent);
		}
		return dtos;
	}
	
	
	
	public void deleteStudent(int id)
	{
	    repository.deleteById(id);
	}
	
	
	
	
	
public StudentDto getById(int id)
{
	Student student= null;
	Optional<Student> op = repository.findById(id);
	
	if(op.isPresent())
	{
		student = op.get();
	}
	
	
	StudentDto updatedStudent = new StudentDto();
	updatedStudent.setId(student.getId());
	updatedStudent.setAddress(student.getAddress());
	updatedStudent.setCourse(student.getCourse());
	updatedStudent.setCourseFees(student.getCourseFees());
	updatedStudent.setEmail(student.getEmail());
	updatedStudent.setGender(student.getGender());
	updatedStudent.setMobileno(student.getMobileno());
	updatedStudent.setName(student.getName());
	updatedStudent.setTimings(Arrays.toString(student.getTimings()));
	return updatedStudent;
}
	
	
	
	
	
public Student saveStudent(Student student)
{
	
	if(student.getCourse().equalsIgnoreCase("Java Full Stack"))
	{
		student.setCourseFees(50000.00);
	}
	else if(student.getCourse().equalsIgnoreCase("Python Full Stack"))
	{
		student.setCourseFees(60000.00);
	}
	else
	{
		student.setCourseFees(80000.00);
	}
	Student savedStudent =repository.save(student);
	
	return savedStudent;
}


}
