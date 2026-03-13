<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Đăng nhập</title>

<style>

body{
margin:0;
font-family:Arial;

background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
color:white;
}

/* khung lớn giống trang chủ */

.liquid-box{

width:700px;
margin:100px auto;
padding:50px 40px;

border-radius:30px;

background:rgba(255,255,255,0.08);

backdrop-filter: blur(20px);
-webkit-backdrop-filter: blur(20px);

border:1px solid rgba(255,255,255,0.25);

box-shadow:
0 10px 40px rgba(0,0,0,0.5),
inset 0 0 20px rgba(255,255,255,0.25),
0 0 15px rgba(255,255,255,0.2);

display:flex;
flex-direction:column;
align-items:center;

}

}

/* tiêu đề */

.login-title{
font-size:36px;
font-weight:bold;
margin-bottom:30px;
}

/* form */

.login-form{

width:420px;
text-align:center;

}
.title-pill{

display:inline-block;

padding:14px 35px;

margin-bottom:30px;

border-radius:40px;

background:rgba(255,255,255,0.25);

backdrop-filter: blur(15px);

border:1px solid rgba(255,255,255,0.35);

color:white;

font-size:20px;
font-weight:600;

box-shadow:
0 6px 15px rgba(0,0,0,0.3),
inset 0 1px 2px rgba(255,255,255,0.8);

}

/* input */

.login-form input{

width:380px;
padding:14px;

margin:12px 0;

border-radius:40px;

background:rgba(255,255,255,0.25);

backdrop-filter: blur(15px);

border:1px solid rgba(255,255,255,0.35);

/* chữ rõ hơn */

color:white;
font-size:15px;
font-weight:500;

outline:none;

box-shadow:
0 6px 15px rgba(0,0,0,0.25),
inset 0 1px 2px rgba(255,255,255,0.8);

}
.login-form input::placeholder{

color:rgba(255,255,255,0.85);
font-weight:500;

}

.login-form input:focus{

box-shadow:
0 0 15px rgba(255,255,255,0.6),
inset 0 2px 6px rgba(0,0,0,0.4);

}

/* button */

.login-form button{

padding:14px 35px;

margin-top:15px;

border-radius:40px;

border:1px solid rgba(255,255,255,0.35);

background:linear-gradient(90deg,#4facfe,#00f2fe);

color:white;

font-size:16px;
font-weight:500;

cursor:pointer;

box-shadow:
0 6px 15px rgba(0,0,0,0.35),
inset 0 1px 2px rgba(255,255,255,0.9);

transition:0.25s;

}

.login-form button:hover{

transform:translateY(-2px);

box-shadow:
0 10px 20px rgba(0,0,0,0.4),
inset 0 1px 2px rgba(255,255,255,1);

}

.login-form button:active{

transform:scale(0.97);

}

/* link */

.login-form a{

padding:6px 15px;

border-radius:20px;

background:rgba(255,255,255,0.25);

border:1px solid rgba(255,255,255,0.35);

color:white;

text-decoration:none;

box-shadow:
0 3px 10px rgba(0,0,0,0.25),
inset 0 1px 2px rgba(255,255,255,0.8);

}
.login-form input:hover,
.login-form button:hover{

transform: scale(1.03);

}

</style>

</head>

<body>

<div class="liquid-box">

<div class="title-pill">
Đăng nhập
</div>

<form class="login-form" action="loginServlet" method="post">

<input type="text" name="username" placeholder="Tên đăng nhập" required>

<input type="password" name="password" placeholder="Mật khẩu" required>

<button type="submit">Đăng nhập</button>

<p>Chưa có tài khoản?
<a href="register.jsp">Đăng ký</a>
</p>

</form>

</div>

</body>
</html>