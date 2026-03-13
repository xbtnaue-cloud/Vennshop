<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Đăng ký</title>

<style>

/* nền */
body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg,#1d4350,#3a7bd5);
    font-family: Arial;
}

/* khung lăng kính */
.liquid-box{
    width:420px;
    padding:40px;
    border-radius:25px;

    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(20px);

    box-shadow:
        inset 0 1px 2px rgba(255,255,255,0.4),
        0 20px 40px rgba(0,0,0,0.4);
}

/* tiêu đề */
.title-pill{
    width:160px;
    margin:auto;
    margin-bottom:25px;
    padding:10px;

    border-radius:30px;
    text-align:center;

    color:white;
    font-weight:bold;

    background: rgba(255,255,255,0.2);

    box-shadow:
        inset 0 2px 4px rgba(255,255,255,0.4),
        0 4px 10px rgba(0,0,0,0.3);
}

/* form */
.register-form{
    display:flex;
    flex-direction:column;
     align-items:center; 
}

/* input */
.register-form input{
    width:100%;
    padding:12px 18px;
    margin:10px 0;

    border-radius:30px;
    border:none;

    background: rgba(255,255,255,0.15);

    color:white;

    outline:none;

    box-shadow:
        inset 0 2px 4px rgba(255,255,255,0.4),
        0 4px 10px rgba(0,0,0,0.3);

    transition:0.25s;
}

.register-form input::placeholder{
    color:#eee;
}

/* focus phóng to */
.register-form input:focus{
    transform:scale(1.05);
}

/* nút đăng ký */
.register-form button{
    width:170px;
    margin:auto;
    margin-top:15px;

    padding:12px;

    border:none;
    border-radius:30px;

    background: linear-gradient(90deg,#4fa3ff,#57e0d2);

    color:white;
    font-weight:bold;

    cursor:pointer;

    box-shadow:0 6px 15px rgba(0,0,0,0.4);

    transition:0.25s;
}

/* hover */
.register-form button:hover{
    transform:scale(1.08);
}

/* text login */
.login-link{
    margin-top:15px;
    text-align:center;
    color:white;
}

/* link */
.login-link a{
    margin-left:8px;
    padding:6px 14px;
    border-radius:20px;

    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(10px);

    color:white;
    text-decoration:none;

    box-shadow:
        inset 0 2px 4px rgba(255,255,255,0.4),
        0 4px 10px rgba(0,0,0,0.25);

    transition: all 0.25s ease;
}

/* hover phóng to nhẹ */
.login-link a:hover{
    transform: scale(1.08);
    background: rgba(255,255,255,0.28);
}

</style>
</head>

<body>

<div class="liquid-box">

<div class="title-pill">
Đăng ký
</div>
<form class="register-form" onsubmit="return registerSuccess()">

<input type="text" placeholder="Tên đăng nhập" required>
<input type="email" placeholder="Email" required>
<input type="password" placeholder="Mật khẩu" required>
<input type="password" placeholder="Nhập lại mật khẩu" required>

<button type="submit">Tạo tài khoản</button>

</form>

<div class="login-link">
Đã có tài khoản?
<a href="login.jsp">Đăng nhập</a>
</div>

</div>
<script>
function registerSuccess(){
    alert("Đăng ký thành công!");
    window.location.href="login.jsp";
    return false;
}
</script>
</body>

</html>