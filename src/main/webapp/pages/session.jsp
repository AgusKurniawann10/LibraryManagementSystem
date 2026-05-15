<%@page session="true"%>

<%
    if(session.getAttribute("login")==null){

        response.sendRedirect("../index.jsp");
    }
%>