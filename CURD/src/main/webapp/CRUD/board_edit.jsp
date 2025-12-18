<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>

<%
    String user = (String)session.getAttribute("loginUser");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int idx = Integer.parseInt(request.getParameter("idx"));

    ArrayList<HashMap<String, String>> boardList =
        (ArrayList<HashMap<String, String>>)application.getAttribute("boardList");

    HashMap<String, String> post = boardList.get(idx);

    if(!user.equals(post.get("writer"))) {
        response.sendRedirect("board_list.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>게시글 수정</title>
</head>
	<body>
		<h2>게시글 수정</h2>
		<form action="board_update.jsp" method="post">
		    <input type="hidden" name="idx" value="<%= idx %>">
		    제목 : <input type="text" name="title" value="<%= post.get("title") %>"><br><br>
		    내용 : <br>
		    <textarea name="content" rows="6" cols="40"><%= post.get("content") %></textarea><br><br>
		    <input type="submit" value="수정">
		</form>
		<a href="board_view.jsp?idx=<%= idx %>">취소</a>
	</body>
</html>