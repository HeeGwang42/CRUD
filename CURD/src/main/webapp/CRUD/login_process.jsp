<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("id");
    String pw = request.getParameter("passwd");

    if("space".equals(id) && "123456".equals(pw)) {
        session.setAttribute("loginUser", id);
        response.sendRedirect("board_list.jsp");
    } else {
%>
        로그인 실패!<br>
        <a href="login.jsp">다시 시도</a>
<%
    }
%>