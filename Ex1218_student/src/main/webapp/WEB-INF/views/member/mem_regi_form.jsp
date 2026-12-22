<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script>
		
			function send(f){
				
				f.action="mem_regi.do";
				f.submit();
				
			}
		
		</script>
	</head>
	<body>
		<form>
			<table>
				<tr>
					<th>번호</th>
					<td>
						<input  value="${vo.idx}"
								name="idx"/>
					</td>
				</tr>
				
				<tr>
					<th>이름</th>
					<td>
						<input  value="${vo.name}"
								name="name"/>
					</td>
				</tr>
				
				<tr>
					<th>아이디</th>
					<td>
						<input  value="${vo.id}"
								name="id"/>
					</td>
				</tr>
				
				<tr>
					<th>비번</th>
					<td>
						<input  value="${vo.pwd}"
								name="pwd"/>
					</td>
				</tr>
				
				<tr>
					<th>이메일</th>
					<td>
						<input  value="${vo.email}"
								name="email"/>
					</td>
				</tr>
				
				<tr>
					<th>주소</th>
					<td>
						<input  value="${vo.addr}"
								name="addr"/>
					</td>
				</tr>
				
				<tr>
					<td>
					<input  type= "button"
							value="등록하기"
							onClick="send(this.form)"/>
					</td>
				</tr>
			</table>
		</form>
	</body>
</html>