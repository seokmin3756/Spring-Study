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
	
	
	
	
	
}
