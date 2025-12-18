<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String user = (String)session.getAttribute("loginUser");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int idx = Integer.parseInt(request.getParameter("idx"));
    String commentText = request.getParameter("comment");

    ArrayList<HashMap<String, Object>> boardList =
        (ArrayList<HashMap<String, Object>>)application.getAttribute("boardList");

    HashMap<String, Object> post = boardList.get(idx);
    ArrayList<HashMap<String, String>> comments =
        (ArrayList<HashMap<String, String>>)post.get("comments");

    HashMap<String, String> comment = new HashMap<>();
    comment.put("writer", user);
    comment.put("content", commentText);

    comments.add(comment);

    response.sendRedirect("board_view.jsp?idx=" + idx);
%>