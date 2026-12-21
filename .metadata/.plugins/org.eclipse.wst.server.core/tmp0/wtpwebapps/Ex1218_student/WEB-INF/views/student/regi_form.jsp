<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script>
		
			function send(f){
				f.action="sh_regi.do";
				f.submit();
				
			}
		
		</script>
		
	</head>
	<body>
	<form>
		<table border ="1">
			<caption>:::학생등록:::</caption>
			<tr>
				<th>이름</th>
				<td>
					<input name="name" />
				</td>
			</tr>
			
			<tr>
				<th>국어</th>
				<td>
					<input name="kor" 
							type="number"/>
				</td>
			</tr>
			
			<tr>
				<th>영어</th>
				<td>
					<input name="eng" 
							type="number"/>
				</td>
			</tr>
			
			<tr>
				<th>수학</th>
				<td>
					<input name="mat" 
							type="number"/>
				</td>
			</tr>
			
			<tr>
				<td colspan="2">
					<input type="button"
							value="등록하기"
							onClick="send(this.form)"/>
				</td>
			</tr>
		</table>
	</form>
	</body>
</html>