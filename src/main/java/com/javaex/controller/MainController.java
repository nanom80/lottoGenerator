package com.javaex.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;


@Controller
public class MainController {
	
	//필드
	
	//생성자
	
	//메소드gs
	
	//메소드일반
	
	//http://localhost:8888/lottoGenerator/main
	@RequestMapping(value="/main", method= {RequestMethod.GET, RequestMethod.POST})
	public String list(Model model) {
		System.out.println("lottoGenerator/main()");
		
		return "main";
	}
	
}
