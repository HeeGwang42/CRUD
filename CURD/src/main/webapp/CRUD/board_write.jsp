<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String user = (String)session.getAttribute("loginUser");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>글쓰기</title>
</head>
<body>
	<h2>게시글 작성</h2>
	<form action="board_post.jsp" method="post">
	    제목 : <input type="text" name="title"><br><br>
	    내용 : <br>
	    <textarea name="content" rows="6" cols="40"></textarea><br><br>
	    <input type="submit" value="등록">
	</form>
	<br>
	<a href="board_list.jsp">목록으로</a>
	</body>
</html>
