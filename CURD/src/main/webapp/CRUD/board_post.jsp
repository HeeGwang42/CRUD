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

    String title = request.getParameter("title");
    String content = request.getParameter("content");

    ArrayList<HashMap<String, Object>> boardList =
        (ArrayList<HashMap<String, Object>>)application.getAttribute("boardList");

    if(boardList == null) {
        boardList = new ArrayList<>();
    }

    HashMap<String, Object> post = new HashMap<>();
    post.put("title", title);
    post.put("content", content);
    post.put("writer", user);
    post.put("hit", 0);
    post.put("comments", new ArrayList<HashMap<String, String>>());

    boardList.add(post);
    application.setAttribute("boardList", boardList);

    response.sendRedirect("board_list.jsp");
%>