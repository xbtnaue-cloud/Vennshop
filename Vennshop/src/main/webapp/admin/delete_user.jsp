<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.sql.*,util.DBConnection"%>

<%

String username=request.getParameter("username");

%>

<style>

body{
margin:0;
font-family:Arial;
background:rgba(0,0,0,0.6);
backdrop-filter:blur(10px);
display:flex;
justify-content:center;
align-items:center;
height:100vh;
color:white;
}

.popup{

width:380px;
padding:30px;

border-radius:25px;

background:rgba(255,255,255,0.08);

border:1px solid rgba(255,255,255,0.25);

backdrop-filter:blur(20px);

box-shadow:0 20px 60px rgba(0,0,0,0.5);

text-align:center;
}

button{

margin:10px;

padding:10px 20px;

border:none;

border-radius:20px;

cursor:pointer;

}

.delete{
background:#F44336;
color:white;
}

.cancel{
background:#777;
color:white;
}

</style>

<div class="popup">

<h2>Xóa tài khoản</h2>

<p>Bạn chắc chắn muốn xóa <b><%=username%></b> ?</p>

<form method="post">

<button class="delete">Xóa</button>

<a href="users.jsp">
<button type="button" class="cancel">Hủy</button>
</a>

</form>

</div>

<%

if(request.getMethod().equalsIgnoreCase("POST")){

Connection conn=DBConnection.getConnection();

PreparedStatement ps=conn.prepareStatement("DELETE FROM taikhoan WHERE username=?");

ps.setString(1,username);

ps.executeUpdate();

response.sendRedirect("users.jsp");

}

%>