package com.aryaandjava.repository;
import org.springframework.data.jpa.repository.JpaRepository;
import com.aryaandjava.entity.Student;


public interface StudentRepository extends JpaRepository<Student,Integer>{

	
	
}
