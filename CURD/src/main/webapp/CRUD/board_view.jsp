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

    ArrayList<HashMap<String, Object>> boardList =
        (ArrayList<HashMap<String, Object>>)application.getAttribute("boardList");

    HashMap<String, Object> post = boardList.get(idx);

    // 조회수 증가
    int hit = (Integer)post.get("hit");
    post.put("hit", hit + 1);

    ArrayList<HashMap<String, String>> comments =
        (ArrayList<HashMap<String, String>>)post.get("comments");
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>게시글 보기</title>
</head>
	<body>
	
	<h2>게시글 상세보기</h2>
	<hr>
	
	제목 : <b><%= post.get("title") %></b><br>
	작성자 : <%= post.get("writer") %><br>
	조회수 : <%= post.get("hit") %><br><br>
	
	<pre><%= post.get("content") %></pre>
	
	<hr>
	
	<!-- 작성자만 수정/삭제 -->
	<%
		if(user.equals(post.get("writer"))) {
	%>
	<a href="board_edit.jsp?idx=<%= idx %>">수정</a> |
	<a href="board_delete.jsp?idx=<%= idx %>"
	   onclick="return confirm('삭제하시겠습니까?');">삭제</a> |
	<%
	}
	%>
	<a href="board_list.jsp">목록</a>
	
	<hr>
	
	<h3>댓글</h3>

	<%
		for(int cidx = 0; cidx < comments.size(); cidx++) {
		    HashMap<String, String> c = comments.get(cidx);
	%>
	    <b><%= c.get("writer") %></b> :
	    <%= c.get("content") %>
	
	    <%
	    	if(user.equals(c.get("writer"))) {
	    %>
	        [<a href="comment_edit.jsp?idx=<%= idx %>&cidx=<%= cidx %>">수정</a>]
	        [<a href="comment_delete.jsp?idx=<%= idx %>&cidx=<%= cidx %>"
	            onclick="return confirm('댓글을 삭제하시겠습니까?');">삭제</a>]
	    <%
	    	}
	    %>
	    <br>
	<%
		}
	%>	
	<hr>
	
	<form action="comment_post.jsp" method="post">
	    <input type="hidden" name="idx" value="<%= idx %>">
	    <textarea name="comment" rows="3" cols="40"></textarea><br>
	    <input type="submit" value="댓글 등록">
	</form>
	
	</body>
</html>