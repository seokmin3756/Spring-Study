package com.kh.dept;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import dao.DeptDAO;
import vo.DeptVO;

@Controller
public class DeptController {
	DeptDAO deptDao;
	
	public void setDeptDao(DeptDAO deptDao) {
		System.out.println("controller");
		this.deptDao = deptDao;
	}
	
	@RequestMapping(value = {"/","/dept_list.do"})
	public String list(Model model) {
		
		List<DeptVO> list =deptDao.selectList();
		
		model.addAttribute("list",list);
		
		return "dept/dept_list";
		
		
	}
	
	//부서등록폼으로 이동
	@RequestMapping("/dept_reg_form.do")
	public String regForm() {
		return "dept/reg_form";
	}
	
	//dept_reg.do?deptno=60&dname=깐부&loc=606
	@RequestMapping("/dept_reg.do")
	public String deptRegi( DeptVO vo ) {
		
		int res = deptDao.deptRegister(vo);
		
		return "redirect: dept_list.do";
	}
	
	//삭제
	@RequestMapping("/dept_del.do")
	public String deptDel(int deptno) {
		
		int res = deptDao.deptDel(deptno);
		
		return "redirect: dept_list.do";
		
	}
	
	//수정 전 조회
	@RequestMapping("/dept_upd_form.do")
	public String deptUpdForm( Model model,int deptno) {
		
		DeptVO vo = deptDao.deptUpdForm(deptno);
		
		model.addAttribute("vo",vo);
		
		return "dept/dept_upd";
	}
	
	//수정
	@RequestMapping("/dept_upd.do")
	public String deptUpd( Model model,DeptVO vo) {
		
		int res = deptDao.deptUpd(vo);
		
		return "redirect: dept_list.do";
		
	}
	
	
	
	
}
