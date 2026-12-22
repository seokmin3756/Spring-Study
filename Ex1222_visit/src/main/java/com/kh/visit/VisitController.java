package com.kh.visit;

import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import dao.VisitDAO;
import vo.VisitVO;

@Controller
public class VisitController {
	
	VisitDAO visitDao;

	public VisitController(VisitDAO visitDao) {
		
		this.visitDao = visitDao;
	}
	
@RequestMapping(value= {"/","/list.do"})
	public String list(Model model) {
		
	List<VisitVO> list = visitDao.selectList();
	
	model.addAttribute("list",list);
	
	return "/visit/visit_list";
}

//새글등록 폼으로 이동
@RequestMapping("/insert_form.do")
	public String insert_form() {
		return "/visit/visit_insert";
}
//새글등록
@RequestMapping("/insert.do")
	public String insert(VisitVO vo,
						HttpServletRequest request) {
	vo.setIp(request.getRemoteAddr());
	
	int res = visitDao.insert(vo);
	return "redirect:/list.do";
	
}

//삭제
@RequestMapping("/delete.do")
	public String delete(int idx) {
	
	int res = visitDao.delete(idx);
	
	return "redirect:/list.do";
}

}
