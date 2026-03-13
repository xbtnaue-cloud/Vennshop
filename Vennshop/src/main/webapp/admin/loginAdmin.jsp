<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Admin Login</title>

<style>

/* BACKGROUND */

body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:Segoe UI,Arial;

    background:
    radial-gradient(circle at 20% 20%,#1f4e79,transparent 40%),
    radial-gradient(circle at 80% 80%,#3b3b98,transparent 40%),
    linear-gradient(120deg,#0f2027,#203a43,#2c5364);

    overflow:hidden;
}


/* floating blur lights */

body::before,
body::after{

content:"";

position:absolute;

width:400px;
height:400px;

background:rgba(255,255,255,0.08);

filter:blur(120px);

border-radius:50%;

animation:float 10s infinite alternate;

}

body::after{
right:-100px;
bottom:-100px;
animation-delay:2s;
}

@keyframes float{
from{transform:translateY(0)}
to{transform:translateY(-40px)}
}


/* MAIN GLASS CARD */

.glass-card{

width:420px;

padding:60px 55px;

border-radius:30px;

background:rgba(255,255,255,0.06);

backdrop-filter:blur(25px);

border:1px solid rgba(255,255,255,0.3);

box-shadow:

0 30px 80px rgba(0,0,0,0.6),

inset 0 1px 2px rgba(255,255,255,0.5);

text-align:center;

position:relative;

}


/* glass shine */

.glass-card::before{

content:"";

position:absolute;

inset:0;

border-radius:30px;

background:linear-gradient(
120deg,
rgba(255,255,255,0.4),
rgba(255,255,255,0.05),
rgba(255,255,255,0.4)
);

opacity:0.2;

pointer-events:none;

}


/* TITLE */

.title{

font-size:28px;

font-weight:600;

color:white;

margin-bottom:40px;

letter-spacing:1px;

}


/* INPUT */

.glass-input{

width:100%;

padding:16px 22px;

border-radius:40px;

border:none;

margin:0 auto 20px auto;

background:rgba(255,255,255,0.15);

color:white;

font-size:15px;

outline:none;

display:block;

box-sizing:border-box;

box-shadow:
inset 0 2px 6px rgba(0,0,0,0.35),
0 6px 18px rgba(0,0,0,0.4);

transition:0.25s;

}

.glass-input:focus{

background:rgba(255,255,255,0.22);

transform:scale(1.03);

}

.glass-input::placeholder{

color:rgba(255,255,255,0.8);

}


/* LOGIN BUTTON */

.login-btn{

margin-top:8px;

width:100%;

padding:15px;

border:none;

border-radius:40px;

background:linear-gradient(135deg,#00dbde,#3a7bd5);

color:white;

font-size:16px;

cursor:pointer;

transition:0.3s;

box-shadow:

0 10px 30px rgba(0,0,0,0.5),

inset 0 1px 2px rgba(255,255,255,0.6);

}

.login-btn:hover{

transform:translateY(-3px) scale(1.02);

box-shadow:

0 18px 40px rgba(0,0,0,0.6);

}


/* footer */

.footer{

margin-top:25px;

font-size:12px;

color:rgba(255,255,255,0.6);

}
/* ERROR GLASS */

.error-box{

margin-top:15px;

padding:10px;

border-radius:14px;

background:rgba(255,80,80,0.15);

border:1px solid rgba(255,120,120,0.6);

color:#ff4d4d;

font-size:13px;

text-align:center;

font-weight:600;

}
</style>

</head>

<body>

<div class="glass-card">

<div class="title">ADMIN LOGIN</div>


<form action="<%=request.getContextPath()%>/AdminLoginServlet" method="post">

<input class="glass-input" type="text" name="username" placeholder="Tên đăng nhập" required>

<input class="glass-input" type="password" name="password" placeholder="Mật khẩu" required>

<button class="login-btn" type="submit">Đăng nhập</button>

</form>

<div class="footer">
Admin Control Panel
</div>
<%
String error = request.getParameter("error");
if(error != null){
%>

<div class="error-box">
Sai tên đăng nhập hoặc mật khẩu!
</div>

<%
}
%>
</div>

</body>
</html>