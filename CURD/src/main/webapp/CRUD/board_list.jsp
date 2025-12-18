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

    ArrayList<HashMap<String, Object>> boardList =
    	    (ArrayList<HashMap<String, Object>>)application.getAttribute("boardList");

    if(boardList == null) {
        boardList = new ArrayList<>();
        application.setAttribute("boardList", boardList);
    }
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>게시판 목록</title>
</head>
<body>
	<h2>게시판</h2>
	<p><b><%= user %></b> 님 로그인 중</p>
	<a href="board_write.jsp">글쓰기</a> |
	<a href="logout.jsp">로그아웃</a>
	<hr>
	<table border="1" width="600">
	<tr>
	    <th>번호</th>
	    <th>제목</th>
	    <th>작성자</th>
	    <th>조회수</th>
	</tr>
	
	<%
	for(int i = boardList.size() - 1; i >= 0; i--) {
		HashMap<String, Object> post = boardList.get(i);
	%>
	<tr>
	    <td><%= i + 1 %></td>
	    <td>
	        <a href="board_view.jsp?idx=<%= i %>">
	            <%= post.get("title") %>
	        </a>
	    </td>
	    <td><%= post.get("writer") %></td>
	    <td><%= post.get("hit") %></td>
	</tr>
	<%
	}
	%>
</table>
	</body>
</html>