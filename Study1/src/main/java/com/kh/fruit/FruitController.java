package com.kh.fruit;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import dao.FruitDAO;

@Controller
public class FruitController {
	
	FruitDAO fruitDao;
	
	public void setFruitDao(FruitDAO fruitDao) {
		this.fruitDao = fruitDao;
	}
	
	@RequestMapping(value={"/", "/list.do"})
	public String  list(Model model) {
		
		return "fruit/fruit_list";
	}
	
}
