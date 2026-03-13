<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="menu.jsp" %>
<%@ page import="java.sql.*,util.DBConnection" %>
<%
String errorMessage = null;
%>
<%
request.setCharacterEncoding("UTF-8");

Connection conn = null;
PreparedStatement ps = null;

try{

conn = DBConnection.getConnection();

/* XÓA KHÁCH */

/* XÓA KHÁCH */

if(request.getParameter("delete")!=null){

try{

String sql="DELETE FROM khachhang WHERE id=?";
ps=conn.prepareStatement(sql);
ps.setInt(1,Integer.parseInt(request.getParameter("delete")));
ps.executeUpdate();

response.sendRedirect("customers.jsp");

}catch(SQLException ex){

errorMessage="Không thể xóa khách hàng vì khách hàng đã có đơn hàng.";

}

}

/* KHÓA / MỞ KHÓA */

if(request.getParameter("lock")!=null){

int id=Integer.parseInt(request.getParameter("lock"));

String check="SELECT trangthai FROM khachhang WHERE id=?";
ps=conn.prepareStatement(check);
ps.setInt(1,id);
ResultSet rsCheck=ps.executeQuery();

if(rsCheck.next()){

String tt=rsCheck.getString("trangthai");

String newStatus = tt.equals("hoatdong") ? "khoa" : "hoatdong";

String update="UPDATE khachhang SET trangthai=? WHERE id=?";
ps=conn.prepareStatement(update);
ps.setString(1,newStatus);
ps.setInt(2,id);
ps.executeUpdate();
}

response.sendRedirect("customers.jsp");
}

/* THÊM KHÁCH */

if(request.getParameter("ten")!=null){

String sql="INSERT INTO khachhang(ten,email,matkhau,sdt,diachi,trangthai) VALUES(?,?,?,?,?,?)";

ps=conn.prepareStatement(sql);

ps.setString(1,request.getParameter("ten"));
ps.setString(2,request.getParameter("email"));
ps.setString(3,request.getParameter("matkhau"));
ps.setString(4,request.getParameter("sdt"));
ps.setString(5,request.getParameter("diachi"));
ps.setString(6,"hoatdong");

ps.executeUpdate();

response.sendRedirect("customers.jsp");
}

/* SỬA KHÁCH */

if(request.getParameter("edit_id")!=null){

String sql="UPDATE khachhang SET ten=?,email=?,matkhau=?,sdt=?,diachi=? WHERE id=?";

ps=conn.prepareStatement(sql);

ps.setString(1,request.getParameter("edit_ten"));
ps.setString(2,request.getParameter("edit_email"));
ps.setString(3,request.getParameter("edit_matkhau"));
ps.setString(4,request.getParameter("edit_sdt"));
ps.setString(5,request.getParameter("edit_diachi"));
ps.setInt(6,Integer.parseInt(request.getParameter("edit_id")));

ps.executeUpdate();

response.sendRedirect("customers.jsp");
}

}catch(Exception e){
out.println(e);
}
%>

<style>

body{
margin:0;
font-family:Arial;
background: linear-gradient(120deg,#0f2027,#203a43,#2c5364);
color:white;
}

.content{
margin-left:250px;
margin-right:1px;
padding:40px;
}

h2{
margin-bottom:20px;
}

/* TABLE */

table{
width:100%;
border-collapse:collapse;
border-radius:20px;
overflow:hidden;
backdrop-filter:blur(15px);
background:rgba(255,255,255,0.06);
border:1px solid rgba(255,255,255,0.2);
}

th,td{
padding:14px;
text-align:center;
}

th{
background:rgba(255,255,255,0.15);
}

tr{
border-top:1px solid rgba(255,255,255,0.1);
}

tr:hover{
background:rgba(255,255,255,0.08);
}

/* STATUS */

/* TRẠNG THÁI */

.status{
display:inline-block;
padding:4px 12px;

font-size:12px;
font-weight:500;

border-radius:20px;

white-space:nowrap; /* không cho xuống dòng */

backdrop-filter:blur(10px);

box-shadow:
0 3px 10px rgba(0,0,0,0.25),
inset 0 1px 0 rgba(255,255,255,0.3);
}

.active{
background:linear-gradient(135deg,#4CAF50,#2ecc71);
color:white;
}

.block{
background:linear-gradient(135deg,#ff5a4a,#e74c3c);
color:white;
}
/* BUTTON */

.btn-add{
padding:10px 25px;
border-radius:25px;
border:none;
cursor:pointer;
color:white;
background:linear-gradient(135deg,#2ecc71,#27ae60);
}

.btn-edit{
background:#3498db;
color:white;
padding:6px 14px;
border:none;
border-radius:15px;
cursor:pointer;
}

.btn-lock{
background:#f1c40f;
color:black;
padding:6px 14px;
border:none;
border-radius:15px;
cursor:pointer;
}

.btn-delete{
background:#e74c3c;
color:white;
padding:6px 14px;
border:none;
border-radius:15px;
cursor:pointer;
}

/* POPUP */

.popup{
display:none;
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
background:rgba(0,0,0,0.5);
justify-content:center;
align-items:center;
}

.popup-box{
width:400px;
padding:30px;
border-radius:20px;
backdrop-filter:blur(25px);
background:rgba(255,255,255,0.1);
border:1px solid rgba(255,255,255,0.3);
}

.popup-box input{
width:100%;
padding:10px;
margin:8px 0;
border-radius:10px;
border:none;
}
.error-box{
margin:15px 0 20px 0;
padding:14px 20px;

color:white;
font-weight:500;

border-radius:18px;

/* màu đỏ */
background: linear-gradient(135deg,#ff4b3a,#c0392b);

/* liquid glass */
backdrop-filter: blur(12px);
-webkit-backdrop-filter: blur(12px);

border:1px solid rgba(255,255,255,0.25);

box-shadow:
0 8px 25px rgba(0,0,0,0.35),
inset 0 1px 0 rgba(255,255,255,0.25);

/* hiệu ứng mượt */
transition: all 0.4s;
}
/* CỘT QUẢN LÝ */

td:last-child{
display:flex;
flex-direction:column;
gap:8px;
align-items:center;
}

/* STYLE CHUNG CHO BUTTON */

.btn-edit,
.btn-lock,
.btn-delete{
width:70px;
padding:6px 0;

border:none;
border-radius:20px;

font-size:13px;
font-weight:500;

cursor:pointer;

transition:all 0.25s ease;

backdrop-filter:blur(10px);

box-shadow:
0 4px 12px rgba(0,0,0,0.25),
inset 0 1px 0 rgba(255,255,255,0.3);
}

/* SỬA */

.btn-edit{
background:linear-gradient(135deg,#3ca9ff,#2e86de);
color:white;
}

.btn-edit:hover{
transform:translateY(-2px);
box-shadow:0 6px 18px rgba(0,0,0,0.4);
}

/* KHÓA */

.btn-lock{
background:linear-gradient(135deg,#ffd43b,#f1c40f);
color:black;
}

.btn-lock:hover{
transform:translateY(-2px);
box-shadow:0 6px 18px rgba(0,0,0,0.4);
}

/* XÓA */

.btn-delete{
background:linear-gradient(135deg,#ff5a4a,#e74c3c);
color:white;
}

.btn-delete:hover{
transform:translateY(-2px);
box-shadow:0 6px 18px rgba(0,0,0,0.4);
}
</style>

<div class="content">

<h2>Danh sách khách hàng</h2>
<%
if(errorMessage!=null){
%>

<div class="error-box" id="errorBox">
<%=errorMessage%>
</div>

<%
}
%>
<button class="btn-add" onclick="openPopup()">+ Thêm khách hàng</button>

<br><br>

<table>

<tr>
<th>ID</th>
<th>Tên</th>
<th>Email</th>
<th>Mật khẩu</th>
<th>SĐT</th>
<th>Địa chỉ</th>
<th>Trạng thái</th>
<th>Ngày tạo</th>
<th>Quản lý</th>
</tr>

<%
try{

conn=DBConnection.getConnection();
String sql="SELECT * FROM khachhang";
ps=conn.prepareStatement(sql);
ResultSet rs=ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("ten")%></td>
<td><%=rs.getString("email")%></td>
<td><%=rs.getString("matkhau")%></td>
<td><%=rs.getString("sdt")%></td>
<td><%=rs.getString("diachi")%></td>

<td>
<%
String tt=rs.getString("trangthai");
if("hoatdong".equals(tt)){
%>
<span class="status active">Hoạt động</span>
<%
}else{
%>
<span class="status block">Khóa</span>
<%
}
%>
</td>

<td><%=rs.getTimestamp("created_at")%></td>

<td>

<button class="btn-edit"
onclick="openEdit(
'<%=rs.getInt("id")%>',
'<%=rs.getString("ten")%>',
'<%=rs.getString("email")%>',
'<%=rs.getString("matkhau")%>',
'<%=rs.getString("sdt")%>',
'<%=rs.getString("diachi")%>'
)">
Sửa
</button>

<%
String tt2 = rs.getString("trangthai");

if("hoatdong".equals(tt2)){
%>

<a href="customers.jsp?lock=<%=rs.getInt("id")%>">
<button class="btn-lock">Khóa</button>
</a>

<%
}else{
%>

<a href="customers.jsp?lock=<%=rs.getInt("id")%>">
<button class="btn-lock">Hủy khóa</button>
</a>

<%
}
%>

<a href="customers.jsp?delete=<%=rs.getInt("id")%>" onclick="return confirm('Xóa khách hàng?')">
<button class="btn-delete">Xóa</button>
</a>

</td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}
%>

</table>

</div>

<!-- POPUP THÊM -->

<div class="popup" id="popup">

<div class="popup-box">

<h3>Thêm khách hàng</h3>

<form method="post">

<input type="text" name="ten" placeholder="Tên khách" required>
<input type="email" name="email" placeholder="Email" required>
<input type="text" name="matkhau" placeholder="Mật khẩu">
<input type="text" name="sdt" placeholder="SĐT">
<input type="text" name="diachi" placeholder="Địa chỉ">

<button class="btn-add">Thêm</button>

<button type="button" class="btn-delete" onclick="closePopup()">Hủy</button>

</form>

</div>
</div>

<!-- POPUP SỬA -->

<div class="popup" id="editPopup">

<div class="popup-box">

<h3>Sửa khách hàng</h3>

<form method="post">

<input type="hidden" name="edit_id" id="edit_id">

<input type="text" name="edit_ten" id="edit_ten">
<input type="email" name="edit_email" id="edit_email">
<input type="text" name="edit_matkhau" id="edit_matkhau">
<input type="text" name="edit_sdt" id="edit_sdt">
<input type="text" name="edit_diachi" id="edit_diachi">

<button class="btn-add">Lưu</button> <button type="button" class="btn-delete" onclick="closeEdit()">Hủy</button>

</form>

</div>

</div>

<script>

function openPopup(){
document.getElementById("popup").style.display="flex";
}

function closePopup(){
document.getElementById("popup").style.display="none";
}

function openEdit(id,ten,email,matkhau,sdt,diachi){

document.getElementById("editPopup").style.display="flex";

document.getElementById("edit_id").value=id;
document.getElementById("edit_ten").value=ten;
document.getElementById("edit_email").value=email;
document.getElementById("edit_matkhau").value=matkhau;
document.getElementById("edit_sdt").value=sdt;
document.getElementById("edit_diachi").value=diachi;

}

function closeEdit(){
document.getElementById("editPopup").style.display="none";
}
setTimeout(function(){

	var box = document.getElementById("errorBox");

	if(box){
	box.style.display = "none";
	}

	},5000);
</script>
