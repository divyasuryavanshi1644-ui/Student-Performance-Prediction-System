package edu.spps.service;

import java.util.List;

import org.springframework.stereotype.Service;

import edu.spps.model.PerformanceModel;
import edu.spps.model.StudentModel;

@Service
public interface StudentService {
	public List<PerformanceModel> getPerformanceByStudentId(int studentId);

	public StudentModel getStudentByEmail(String email);

}
