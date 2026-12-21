package com.kh.student;


import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import dao.StudentDAO;
import vo.StudentVO;

@Controller
public class StudentController {

	StudentDAO studentDao;
	
	public void setStudentDao(StudentDAO studentDao) {
		this.studentDao = studentDao;
	}
	
	@RequestMapping( "/student_list.do")
	public String list(Model model) {
		
		List<StudentVO> list = studentDao.selectList();
		
		model.addAttribute("list",list);
		
		return "student/student_list";
		
	}
	
	//삭제
	@RequestMapping("/student_del.do")
	public String delete(int no) {
		
		int res = studentDao.delete(no);
		
		return "redirect:student_list.do";
		
	}
	
	//ajax삭제
	@RequestMapping("/sj_del.do")
	@ResponseBody//return값을 콜백으로 돌려보내는 어노테이션
	public String delete2(int no) {
		
		int res =studentDao.delete(no);
		
		String result = "no";
		if(res != 0) {
			//삭제성공 
			result = "yes";
		}
		return result;
	}
	
	//등록폼
	@RequestMapping("/sj_regi_form.do")
	public String regi_form() {
		
		return "student/regi_form";
	}
	
	//등록
	@RequestMapping("/sh_regi.do")
	public String regi(StudentVO vo) {
		int res = studentDao.insert(vo);
		return "redirect:student_list.do";
		
	}
	
	//수정 전 조회
	@RequestMapping("/student_modify_form.do")
	public String modify_form(Model model, int no) {
		StudentVO vo = studentDao.selectOne(no);
		model.addAttribute("vo",vo);
		return "student/modify_form";
	}
	
	//수정
	@RequestMapping("/modify.do")
	public String modify(StudentVO vo) {
		int res = studentDao.update(vo);
		return "redirect:student_list.do";
	}
	
		
	
	
}
