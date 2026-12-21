<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script>
		
		function send(f){
			f.action = "modify.do";
			f.submit();
			
			
		}
		
		</script>
	</head>
	<body>
	<form>
		<table border="1">
			<caption>:::학생정보 수정:::</caption>
			<tr>
			<td>	
			<input type = "hidden"
					name="no"
					value= "${vo.no}"/>
			</td>
			</tr>
			
			<tr>
				<th>이름</th>
				<td>
				<input value="${vo.name}"
						name="name"/>
				</td>
			</tr>
			
			<tr>
				<th>국어</th>
				<td>
				<input value="${vo.kor}"
						name="kor"
						type="number"/>
				</td>
			</tr>
			
			<tr>
				<th>영어</th>
				<td>
				<input value="${vo.eng}"
						name="eng"
						type="number"/>
				</td>
			</tr>
			
			<tr>
				<th>수학</th>
				<td>
				<input value="${vo.mat}"
						name="mat"
						type="number"/>
				</td>
			</tr>
			
			<tr>
				<td>
					<input type="button"
							value="수정하기"
							onClick="send(this.form)"/>
				</td>
			</tr>
		</table>
	</form>
	</body>
</html>