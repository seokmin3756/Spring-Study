<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body>
		<table border ="1">
			<tr>
				<td>번호</td>
				<td>이름</td>
				<td>아이디</td>
				<td>비번</td>
				<td>이메일</td>
				<td>주소</td>
			</tr>
			
		<c:forEach var="vo" items="${list}">
		
			<tr>
				<td>${vo.idx}</td>
				<td>${vo.name}</td>
				<td>${vo.id}</td>
				<td>${vo.pwd}</td>
				<td>${vo.email}</td>
				<td>${vo.addr}</td>
			</tr>
		
		</c:forEach>	
			
		</table>
	</body>
</html>