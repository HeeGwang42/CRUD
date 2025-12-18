<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.HashMap" %>

<%
    request.setCharacterEncoding("UTF-8");

    String user = (String)session.getAttribute("loginUser");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int idx = Integer.parseInt(request.getParameter("idx"));
    String title = request.getParameter("title");
    String content = request.getParameter("content");

    ArrayList<HashMap<String, String>> boardList =
        (ArrayList<HashMap<String, String>>)application.getAttribute("boardList");

    HashMap<String, String> post = boardList.get(idx);

    if(user.equals(post.get("writer"))) {
        post.put("title", title);
        post.put("content", content);
    }

    response.sendRedirect("board_view.jsp?idx=" + idx);
%>