<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		
		<link rel="stylesheet"
				href="/visit/resources/css/visit.css"/>
				
		<script>
		
			function del(f){
				
				let pwd = f.pwd.value;
				let c_pwd = f.c_pwd.value;
				
				if(pwd != c_pwd){
					alert("비밀번호 불일치");
					return;
				}
				if(!confirm("삭제할까요?")){
					return;
				}
				
				let url="delete.do";
				let param="idx="+f.idx.value;
				
			}
		
		</script>
	</head>
	<body>
	<div id = "main_box">
	
		<h1> :::방명록:::</h1>
		
		<div align="center">
			<input type ="button"
					value="글쓰기"
					onClick = "location.href='insert_form.do'"/>
		</div>
	
		<c:forEach var="vo" items="${list}">
			<div class="visit_box">
				<div class = "type_content">${vo.content}</div>
				
				<div class="type_name">
					${vo.name}(${vo.ip})
				</div>
				
				<div class="type_regdate">
					작성일 : ${vo.regdate}
				</div>
			</div>
			
			<div>
				<form>
				<input type= "hidden" name="idx"
						value="${vo.idx}"/>
						
				<input type= "hidden" name="pwd"
						value="${vo.pwd}"/>
						
				비밀번호 <input type = "password"
							  name = "c_pwd"/>	
				
				<input type="button"
						value="수정"/>			  
				
				<input type="button"
						value="삭제"
						onClick="del(this.form)"/>		
				</form>
				
			</div>
		</c:forEach>
	
	</div>
	</body>
</html>