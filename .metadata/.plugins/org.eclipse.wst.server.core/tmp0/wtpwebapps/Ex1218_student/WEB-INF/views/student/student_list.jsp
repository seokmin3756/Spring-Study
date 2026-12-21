<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script src="/student/resources/js/httpRequest.js"></script>
		<script>
		
		function del(no){
			
			let url ="sj_del.do";
			let param = "no="+no;
			sendRequest(url,param,resultFn,"get");
			
			
		function resultFn(){
			
			if(xhr.readyState ==4 &&
					xhr.status ==200){
				
			
			let data =xhr.responseText;
			
			if(data == 'yes'){
				alert("삭제성공");
				location.href="student_list.do"
			}else{
				alert("삭제실패");
			}
		}	
			
			
		}	
		}
		
		function modify(no){
			location.href="student_modify_form.do?no="+no;
			
		}
		
		</script>
	</head>
	<body>
		<table border="1">
		<caption>:::학생목록:::</caption>
		
		<tr>
			<td colspan="6">
				<input type="button"
						value = "등록"
						onClick="location.href='sj_regi_form.do'"/>
			</td>
		</tr>
		
			<tr>
				<th>번호</th>
				<th>이름</th>
				<th>국어</th>
				<th>영어</th>
				<th>수학</th>
				<th colspan="2">비고</th>
			</tr>
		
		<c:forEach var="vo" items="${list}">
		
			<tr>
				<td>${vo.no }</td>
				<td>${vo.name }</td>
				<td>${vo.kor }</td>
				<td>${vo.eng }</td>
				<td>${vo.mat }</td>
				<td>
					<input type="button"
						value="삭제"
						onClick="location.href='student_del.do?no=${vo.no}'"/>
				</td>
				<td>
					<input type = "button"
							value="ajax삭제"
							onClick = "del('${vo.no}')"/>
					
					<input type = "button"
							value="수정"
							onClick = "modify('${vo.no}')"/>
				
				</td>
				
			</tr>
		
		</c:forEach>
		</table>
	</body>
</html>