<%@ page import="java.util.ArrayList" %>
<%@ page import="view.ViewBean" %>
<%@ page import="view.View" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setCharacterEncoding("UTF-8");
%>
<%


    int empno = 0, sal = 0, deptno = 0;
    String ename, job, hiredate,comm,mgr;
    ViewBean vb = new ViewBean();
    ArrayList<View> setlist = vb.addList();
%>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <center>
    <table border="1" width="800" cellspacing="0">
        <tr height="25">
            <td width="80" align="center">사원번호</td>
            <td width="80" align="center">사원명</td>
            <td width="150" align="center">직급</td>
            <td width="120" align="center">상관번호</td>
            <td width="250" align="center">입사일자</td>
            <td width="80" align="center">급여</td>
            <td width="80" align="center">커미션</td>
            <td width="100" align="center">부서번호</td>
        </tr>
            <%
        for(int i=0;i< setlist.size();i++){
            View view = setlist.get(i);
            empno = view.getEmpno();
            ename = view.getEname();
            job = view.getJob();
            mgr = view.getMgr();
            hiredate = view.getHiredate();
            sal = view.getSal();
            comm = String.valueOf(view.getComm());
            deptno = view.getDeptno();
            %>
        <tr>
            <td><%= empno %></td>
            <td><%= ename %></td>
            <td><%= job %></td>
            <td><%= mgr %></td>
            <td><%= hiredate %></td>
            <td><%= sal %></td>
            <td><%= comm %></td>
            <td><%= deptno %></td>
        <%
        }
    %>
</center>
</body>
</html>
