
package edu.spps.repository;

import java.util.List;

import edu.spps.model.AdminModel;
import edu.spps.model.PerformanceModel;
import edu.spps.model.StudentModel;
import edu.spps.model.SubjectModel;
import edu.spps.model.TeacherModel;

public interface AdminRepository {
	public boolean addTeacher(TeacherModel model);

	public List<SubjectModel> getAllSubjects();

	public List<TeacherModel> getAllTeacher();

	public boolean deleteTeacher(int id);

	TeacherModel getTeacherById(int id);

	public boolean updateTeacher(TeacherModel teacher);

	public List<TeacherModel> searchTeacher(String keyword);

	public List<StudentModel> getAllStudents();
	public List<StudentModel> searchStudent(String word);

	public boolean updateTeacherStatus(int id, String status);

	public boolean updateAdmin(AdminModel admin);
	AdminModel findAdminByEmail(String email);
	public List<PerformanceModel> getAllPerformance();

}
