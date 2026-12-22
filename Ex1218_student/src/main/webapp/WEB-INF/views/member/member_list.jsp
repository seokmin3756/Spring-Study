<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script>
		
			function del(f){
				f.action=" mem_del.do?idx="+idx;
				f.submit();
				
			}
			
		
		
		</script>
	</head>
	<body>
		<table border ="1">
		<caption>:::회원목록:::</caption>
			<tr>
				<td>번호</td>
				<td>이름</td>
				<td>아이디</td>
				<td>비번</td>
				<td>이메일</td>
				<td>주소</td>
				<td>비고</td>
			</tr>
			
		<c:forEach var="vo" items="${list}">
		
			<tr>
				<td>${vo.idx}</td>
				<td>${vo.name}</td>
				<td>${vo.id}</td>
				<td>${vo.pwd}</td>
				<td>${vo.email}</td>
				<td>${vo.addr}</td>
				<td>
					<input type = "button"
							value="삭제"
							onClick="del(this.form)"/>
					<input type = "button"
							value="수정"
							onClick="location.href='modify_form.do?idx=${vo.idx}'"/>		
				</td>
			</tr>
		
		</c:forEach>	
		
		<tr>
			<td colspan="7" align="center">
			
				<input type="button"
						value="회원등록"
						onClick="location.href='mem_regi_form.do'"/>
			
				<input type="button"
						value="성적테이블 보기"
						onClick="location.href='student_list.do'"/>
				
			</td>
		</tr>
			
		</table>
	</body>
</html>