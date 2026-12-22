<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		
		<script>
		
			function send(f){
			
				let name = f.name.value;
				let content = f. content.value;
				let pwd = f.pwd.value;
				
				if(name=== ''){
					alert("작성자를 입력하세요");
					return;
				}
				if(content===''){
					alert("내용을 입력하세요");
					return;
				}
				if(pwd===''){
					alert("비밀번호를 입력하세요");
					return;
				}
				
			f.action="insert.do"
			f.method="post";
			f.submit();
			}
		
		</script>
	</head>
	<body>
	<form>
	<table border="1" align="center">
		<caption>:::새 글 작성:::</caption>
		<tr>	
			<th>이름</th>
			<td>
				<input name="name">
			</td>
		</tr>
		<tr>
			<th>내용</th>
			<td><textarea name="content" rows="5" cols="50" style="resize:none" wrap="on"></textarea></td>
		</tr>
		<tr>	
			<th>비밀번호</th>
			<td>
				<input  type = "password"
						name = "pwd"/>
			</td>
		</tr>
		<tr>	
			<td colspan="2" align="center">
				<input type = "button"
						value="등록하기"
						onClick="send(this.form)"/>
						
				<input type = "button"
					   value= "목록으로"
					   onClick="history.back()"/>		
			</td>
		</tr>
		
	
		
			
	</table>
	</form>
	</body>
</html>