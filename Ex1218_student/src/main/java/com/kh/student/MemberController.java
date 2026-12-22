package com.kh.student;



import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import dao.MemberDAO;
import vo.MemberVO;

@Controller
public class MemberController {
	
	MemberDAO memDao;

	public MemberController(MemberDAO memDao ) {
		this.memDao = memDao;
		
	}
	@RequestMapping(value={"/","/list.do"})
	public String list(Model model) {
	
	List<MemberVO> list = memDao.selectList();
	
	model.addAttribute("list",list);
	
	return "member/member_list";
	}
	
	@RequestMapping("/mem_del.do")
	public String delete(int idx) {
		
	int res = memDao.delete(idx);
	
	return "redirect: list.do";
			
	}
	
	@RequestMapping("mem_regi_form.do")
	public String regiForm() {
		
		return "member/mem_regi_form";
	}
	
	@RequestMapping("mem_regi.do")
	public String regi(MemberVO vo) {
		
		int res = memDao.insert(vo);
		
		return "redirect: list.do";
		
	}
	
	
	
	
}
