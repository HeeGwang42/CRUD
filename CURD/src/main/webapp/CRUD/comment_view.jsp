<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    String user = (String)session.getAttribute("loginUser");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int idx = Integer.parseInt(request.getParameter("idx"));
    int cidx = Integer.parseInt(request.getParameter("cidx"));

    ArrayList<HashMap<String, Object>> boardList =
        (ArrayList<HashMap<String, Object>>)application.getAttribute("boardList");

    HashMap<String, Object> post = boardList.get(idx);
    ArrayList<HashMap<String, String>> comments =
        (ArrayList<HashMap<String, String>>)post.get("comments");

    HashMap<String, String> comment = comments.get(cidx);

    if(!user.equals(comment.get("writer"))) {
        response.sendRedirect("board_view.jsp?idx=" + idx);
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>댓글 수정</title>
</head>
<body>
	<h3>댓글 수정</h3>
	<form action="comment_update.jsp" method="post">
	    <input type="hidden" name="idx" value="<%= idx %>">
	    <input type="hidden" name="cidx" value="<%= cidx %>">
	    <textarea name="content" rows="3" cols="40"><%= comment.get("content") %></textarea><br>
	    <input type="submit" value="수정">
	</form>
	<a href="board_view.jsp?idx=<%= idx %>">취소</a>
	</body>
</html>