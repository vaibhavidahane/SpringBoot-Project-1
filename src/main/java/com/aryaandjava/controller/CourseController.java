package com.aryaandjava.controller;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.ui.Model;
import com.aryaandjava.entity.Student;
import org.springframework.web.bind.annotation.PostMapping;
import com.aryaandjava.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.web.bind.annotation.PathVariable;
import com.aryaandjava.entity.StudentDto;
import com.aryaandjava.repository.StudentRepository;
import java.util.List;

@Controller
public class CourseController {

	private final StudentRepository studentRepository;
	
	@Autowired
	StudentService studentService;
	
	CourseController(StudentRepository studentRepository)
	{
		this.studentRepository = studentRepository;
	}
	
	
	
	
	@GetMapping("/getAllStudents")
	public String getAllStudents(Model model)
	{
		List<StudentDto> allStudents = studentService.getAllStudents();
		model.addAttribute("students",allStudents);
		
		return "students";
	}
	
	
	
	
	
	
	@GetMapping("/edit/{id}")
	public String editStudent(@PathVariable int id, Model model)
	{
	    Student student = studentRepository.findById(id).orElse(null);

	    model.addAttribute("student", student);

	    return "update-student";
	}
	
	@PostMapping("/update")
	public String updateStudent(Student student)
	{
	    studentService.saveStudent(student);

	    return "redirect:/getAllStudents";
	}
	
	@GetMapping("/delete/{id}")
	public String deleteStudent(@PathVariable int id)
	{
	    studentService.deleteStudent(id);

	    return "redirect:/getAllStudents";
	}	
	
	

	
	
	
	
@GetMapping	("/courses")
public String getCourses()
{
	return "courses";
}
	

@GetMapping("/contact")
public String getContact()
{
return "contact";	
}


@GetMapping("/login")
public String getLogin()
{
	return "login";
}



@GetMapping("/register")

public String getregister()
{
	
	return "register";
}


	@GetMapping("/enroll")
public String getEnrollmentForm(Model model)
{
		Student student = new Student();
		
//		student.setMobileno("123456789");
//		student.setName("aryandjava");
//		student.setEmail("Arya@gmail.com");
		model.addAttribute("student",student);
return "enrollment-form";	
}

	
	@PostMapping("/save")
	public String saveStudent(Student student,Model model)
	{
//		System.err.println(student);

	Student savedStudent=	studentService.saveStudent(student);
		model.addAttribute("msg","Student Registration Successful !");
	//System.out.println(savedStudent.getId());	
	
		return "redirect:/dashboard/"+savedStudent.getId();
	
	}
	
	
	
	
	
	@GetMapping("/dashboard/{id}")
public String getStudentDashboard(@PathVariable int id,Model model)
{
		System.out.println(id);
	StudentDto student =studentService.getById(id);
	
	model.addAttribute("student",student);
	return "dashboard";
}
	


	@GetMapping("/")
	public String homePage()
	{
		return  "home";
	}
}
