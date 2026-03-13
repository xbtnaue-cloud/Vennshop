<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,util.DBConnection"%>

<%
request.setCharacterEncoding("UTF-8");
Connection conn=null;
PreparedStatement ps=null;
ResultSet rs=null;
%>

<%

/* DELETE */

if(request.getParameter("delete")!=null){

conn=DBConnection.getConnection();

String sql="DELETE FROM giohang WHERE id=?";

ps=conn.prepareStatement(sql);
ps.setInt(1,Integer.parseInt(request.getParameter("delete")));
ps.executeUpdate();

response.sendRedirect("cart.jsp");

}

/* ADD */

String action = request.getParameter("action");

if(action!=null && action.equals("add")){

conn=DBConnection.getConnection();

String sql="INSERT INTO giohang(khachhang_id,sanpham_id,size_id,mau_id,soluong) VALUES(?,?,?,?,?)";

ps=conn.prepareStatement(sql);

int kh = Integer.parseInt(request.getParameter("khachhang_id"));
int sp = Integer.parseInt(request.getParameter("sanpham_id"));
int size = Integer.parseInt(request.getParameter("size_id"));
int mau = Integer.parseInt(request.getParameter("mau_id"));
int sl = Integer.parseInt(request.getParameter("soluong"));

ps.setInt(1,kh);
ps.setInt(2,sp);
ps.setInt(3,size);
ps.setInt(4,mau);
ps.setInt(5,sl);

ps.executeUpdate();

response.sendRedirect("cart.jsp");

}

/* UPDATE */

if(action!=null && action.equals("update")){

conn=DBConnection.getConnection();

String sql="UPDATE giohang SET khachhang_id=?,sanpham_id=?,size_id=?,mau_id=?,soluong=? WHERE id=?";

ps=conn.prepareStatement(sql);

ps.setInt(1,Integer.parseInt(request.getParameter("khachhang_id")));
ps.setInt(2,Integer.parseInt(request.getParameter("sanpham_id")));
ps.setInt(3,Integer.parseInt(request.getParameter("size_id")));
ps.setInt(4,Integer.parseInt(request.getParameter("mau_id")));
ps.setInt(5,Integer.parseInt(request.getParameter("soluong")));
ps.setInt(6,Integer.parseInt(request.getParameter("id")));

ps.executeUpdate();

response.sendRedirect("cart.jsp");

}

%>

<html>
<head>

<title>Quản lý giỏ hàng</title>

<style>

body{
margin:0;
font-family:Arial;
background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
color:white;
}

.content{
margin-left:280px;
padding:40px;
}

.cart-box{

max-width:1100px;
margin:auto;

padding:30px;

background:rgba(255,255,255,0.08);
backdrop-filter:blur(15px);

border-radius:20px;

border:1px solid rgba(255,255,255,0.2);

box-shadow:0 10px 40px rgba(0,0,0,0.4);

}

table{
width:100%;
border-collapse:collapse;
margin-top:20px;
}

th{
background:rgba(255,255,255,0.1);
padding:12px;
}

td{
padding:12px;
text-align:center;
border-bottom:1px solid rgba(255,255,255,0.1);
}

.product-img{
width:65px;
border-radius:10px;
}

.glass-btn{

padding:7px 16px;

border:none;
border-radius:18px;

font-size:13px;
font-weight:500;

cursor:pointer;

backdrop-filter:blur(12px);

box-shadow:
0 6px 15px rgba(0,0,0,0.35),
inset 0 1px 0 rgba(255,255,255,0.35);

transition:all .25s ease;
}


.glass-btn:hover{
transform:scale(1.05);
}

.modal{

display:none;

position:fixed;

top:0;
left:0;

width:100%;
height:100%;

background:rgba(0,0,0,0.6);

backdrop-filter:blur(10px);

justify-content:center;
align-items:center;

}

.modal-content{

width:420px;

padding:30px;

border-radius:25px;

background:linear-gradient(
145deg,
rgba(255,255,255,0.2),
rgba(255,255,255,0.05)
);

backdrop-filter:blur(25px);

border:1px solid rgba(255,255,255,0.3);

text-align:center;

}

input,select{

width:100%;

padding:10px;

border-radius:10px;

border:none;

margin-top:10px;

}
.btn-edit{
background:linear-gradient(135deg,#3ca9ff,#2e86de);
color:white;
}

.btn-edit:hover{
transform:translateY(-2px) scale(1.05);
box-shadow:0 8px 20px rgba(0,0,0,0.5);
}
.btn-delete{
background:linear-gradient(135deg,#ff5a4a,#e74c3c);
color:white;
}

.btn-delete:hover{
transform:translateY(-2px) scale(1.05);
box-shadow:0 8px 20px rgba(0,0,0,0.5);
}
/* NÚT THÊM */

.btn-add{

padding:10px 22px;

border:none;
border-radius:25px;

font-size:14px;
font-weight:600;

color:white;

cursor:pointer;

background:linear-gradient(135deg,#2ecc71,#27ae60);

backdrop-filter:blur(12px);

box-shadow:
0 6px 18px rgba(0,0,0,0.35),
inset 0 1px 0 rgba(255,255,255,0.3);

transition:all .25s ease;

}

/* hover */

.btn-add:hover{

transform:translateY(-2px) scale(1.05);

box-shadow:
0 10px 25px rgba(0,0,0,0.5),
inset 0 1px 0 rgba(255,255,255,0.4);

}
</style>

</head>

<body>

<jsp:include page="menu.jsp"/>

<div class="content">

<div class="cart-box">

<h2>🛒 Quản lý giỏ hàng</h2>

<button class="glass-btn btn-add" onclick="openAdd()">+ Thêm</button>

<table>

<tr>

<th>Hình</th>
<th>Khách hàng</th>
<th>Sản phẩm</th>
<th>Size</th>
<th>Màu</th>
<th>Giá</th>
<th>Số lượng</th>
<th>Chức năng</th>

</tr>

<%

conn=DBConnection.getConnection();

String sql="SELECT g.*,k.ten as tenkh,s.tensp,s.gia,s.hinhanh,si.ten_size,m.ten_mau "+
		"FROM giohang g "+
		"JOIN khachhang k ON g.khachhang_id=k.id "+
		"JOIN sanpham s ON g.sanpham_id=s.id "+
		"JOIN size si ON g.size_id=si.id "+
		"JOIN mau m ON g.mau_id=m.id "+
		"ORDER BY g.id ASC";
ps=conn.prepareStatement(sql);
rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>

<img src="images/<%=rs.getString("hinhanh")%>" class="product-img">

</td>

<td><%=rs.getString("tenkh")%></td>

<td><%=rs.getString("tensp")%></td>

<td><%=rs.getString("ten_size")%></td>

<td><%=rs.getString("ten_mau")%></td>

<td><%=rs.getBigDecimal("gia")%> đ</td>

<td><%=rs.getInt("soluong")%></td>

<td>

<button class="glass-btn btn-edit"

onclick="openEdit(
<%=rs.getInt("id")%>,
<%=rs.getInt("khachhang_id")%>,
<%=rs.getInt("sanpham_id")%>,
<%=rs.getInt("size_id")%>,
<%=rs.getInt("mau_id")%>,
<%=rs.getInt("soluong")%>
)"

>Sửa</button>

<a href="cart.jsp?delete=<%=rs.getInt("id")%>">

<button class="glass-btn btn-delete">Xóa</button>

</a>

</td>

</tr>

<%}%>

</table>

</div>
</div>


<!-- ADD -->

<div id="addModal" class="modal">

<div class="modal-content">

<h3>Thêm giỏ hàng</h3>

<form method="post">

<input type="hidden" name="action" value="add">

<select name="khachhang_id">

<%

ps=conn.prepareStatement("SELECT * FROM khachhang");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten")%>

</option>

<%}%>

</select>

<select name="sanpham_id">

<%

ps=conn.prepareStatement("SELECT * FROM sanpham");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("tensp")%>

</option>

<%}%>

</select>

<select name="size_id">

<%

ps=conn.prepareStatement("SELECT * FROM size");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten_size")%>

</option>

<%}%>

</select>

<select name="mau_id">

<%

ps=conn.prepareStatement("SELECT * FROM mau");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten_mau")%>

</option>

<%}%>

</select>

<input type="number" name="soluong" placeholder="Số lượng">

<br><br>

<button class="glass-btn">Thêm</button>

<button type="button" class="glass-btn" onclick="closeAdd()">Đóng</button>

</form>

</div>
</div>


<!-- EDIT -->

<div id="editModal" class="modal">

<div class="modal-content">

<h3>Sửa giỏ hàng</h3>

<form method="post">

<input type="hidden" name="action" value="update">
<input type="hidden" name="id" id="eid">

<select name="khachhang_id" id="ekh">

<%

ps=conn.prepareStatement("SELECT * FROM khachhang");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten")%>

</option>

<%}%>

</select>

<select name="sanpham_id" id="esp">

<%

ps=conn.prepareStatement("SELECT * FROM sanpham");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("tensp")%>

</option>

<%}%>

</select>

<select name="size_id" id="esize">

<%

ps=conn.prepareStatement("SELECT * FROM size");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten_size")%>

</option>

<%}%>

</select>

<select name="mau_id" id="emau">

<%

ps=conn.prepareStatement("SELECT * FROM mau");
rs=ps.executeQuery();
while(rs.next()){

%>

<option value="<%=rs.getInt("id")%>">

<%=rs.getString("ten_mau")%>

</option>

<%}%>

</select>

<input type="number" name="soluong" id="esl">

<br><br>

<button class="glass-btn">Lưu</button>

<button type="button" class="glass-btn" onclick="closeEdit()">Đóng</button>

</form>

</div>
</div>


<script>

function openAdd(){
document.getElementById("addModal").style.display="flex";
}

function closeAdd(){
document.getElementById("addModal").style.display="none";
}

function openEdit(id,kh,sp,size,mau,sl){

document.getElementById("editModal").style.display="flex";

document.getElementById("eid").value=id;
document.getElementById("ekh").value=kh;
document.getElementById("esp").value=sp;
document.getElementById("esize").value=size;
document.getElementById("emau").value=mau;
document.getElementById("esl").value=sl;

}

function closeEdit(){
document.getElementById("editModal").style.display="none";
}

</script>

</body>
</html>