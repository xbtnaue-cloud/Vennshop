<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,util.DBConnection"%>

<jsp:include page="menu.jsp"/>

<%
request.setCharacterEncoding("UTF-8");

Connection conn = null;
String thongbao = "";
String loai = "";

try{

conn = DBConnection.getConnection();

/* thêm */

if(request.getParameter("them")!=null){

int khachhang = Integer.parseInt(request.getParameter("khachhang_id"));
int tongtien = Integer.parseInt(request.getParameter("tongtien"));

PreparedStatement ps = conn.prepareStatement(
"INSERT INTO donhang(khachhang_id,tongtien) VALUES(?,?)"
);

ps.setInt(1,khachhang);
ps.setInt(2,tongtien);

ps.executeUpdate();

response.sendRedirect("orders.jsp");
}

/* cập nhật trạng thái */

if(request.getParameter("capnhat")!=null){

int id = Integer.parseInt(request.getParameter("id"));
String trangthai = request.getParameter("trangthai");

PreparedStatement ps = conn.prepareStatement(
"UPDATE donhang SET trangthai=? WHERE id=?"
);

ps.setString(1,trangthai);
ps.setInt(2,id);

ps.executeUpdate();

response.sendRedirect("orders.jsp");
}

/* sửa */

if(request.getParameter("sua")!=null){

int id = Integer.parseInt(request.getParameter("id"));
int tongtien = Integer.parseInt(request.getParameter("tongtien"));

PreparedStatement ps = conn.prepareStatement(
"UPDATE donhang SET tongtien=? WHERE id=?"
);

ps.setInt(1,tongtien);
ps.setInt(2,id);

ps.executeUpdate();

response.sendRedirect("orders.jsp");
}

/* xoá */

if(request.getParameter("xoa")!=null){

try{

int id = Integer.parseInt(request.getParameter("xoa"));

PreparedStatement ps = conn.prepareStatement(
"DELETE FROM donhang WHERE id=?"
);

ps.setInt(1,id);
ps.executeUpdate();

response.sendRedirect("orders.jsp");

}catch(Exception ex){

thongbao = "Không thể xoá đơn hàng vì đơn này đã có chi tiết sản phẩm!";
loai = "error";

}

}

}catch(Exception e){

thongbao = "Có lỗi xảy ra trong hệ thống!";
loai = "error";

}
%>

<style>

body{
margin:0;
font-family:Arial;
background:linear-gradient(135deg,#1f3c44,#2b5876,#4e4376);
}

/* khung */

.glass-box{

max-width:1000px;
margin:40px;
margin-left:340px;
padding:30px;

background:rgba(255,255,255,0.08);

border-radius:20px;

border:1px solid rgba(255,255,255,0.2);

backdrop-filter:blur(20px);

box-shadow:0 10px 30px rgba(0,0,0,0.3);

color:white;

}

/* table */

table{

width:100%;
border-collapse:collapse;

background:rgba(255,255,255,0.05);

border-radius:10px;

overflow:hidden;

}

th,td{

padding:14px;
text-align:center;

}

th{

background:rgba(255,255,255,0.1);

}

/* button */

.glass-btn{

padding:8px 16px;
border:none;
border-radius:15px;
cursor:pointer;

color:white;

background:linear-gradient(135deg,#42e695,#3bb2b8);

box-shadow:0 5px 15px rgba(0,0,0,0.3);

}

.delete-btn{

background:linear-gradient(135deg,#ff6a6a,#ff3d3d);

}

/* popup */

.popup{

position:fixed;

top:0;
left:0;

width:100%;
height:100%;

background:rgba(0,0,0,0.4);

display:none;

align-items:center;

justify-content:center;

z-index:999;

}

.popup-content{

width:350px;

padding:30px;

border-radius:20px;

background:rgba(255,255,255,0.12);

border:1px solid rgba(255,255,255,0.3);

backdrop-filter:blur(25px);

box-shadow:0 10px 30px rgba(0,0,0,0.4);

color:white;

}

.popup-content input,
.popup-content select{

width:100%;

padding:10px;

margin-top:10px;

border:none;

border-radius:10px;

}

.close{

float:right;

cursor:pointer;

font-size:20px;

}

</style>
<% if(!thongbao.equals("")){ %>

<div class="popup" style="display:flex">

<div class="popup-content">

<h3>Thông báo</h3>

<p><%=thongbao%></p>

<br>

<button class="glass-btn" onclick="this.closest('.popup').style.display='none'">
OK
</button>

</div>

</div>

<% } %>

<div class="glass-box">

<h2>Quản lý đơn hàng</h2>

<button class="glass-btn" onclick="openPopup('addPopup')">
+ Thêm đơn hàng
</button>

<br><br>

<table>

<tr>

<th>ID</th>
<th>Khách hàng</th>
<th>Tổng tiền</th>
<th>Trạng thái</th>
<th>Ngày đặt</th>
<th>Chức năng</th>

</tr>

<%

PreparedStatement ps = conn.prepareStatement(

"SELECT d.id,k.ten,d.tongtien,d.trangthai,d.ngaydat "+
"FROM donhang d JOIN khachhang k ON d.khachhang_id=k.id"

);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("ten")%></td>

<td><%=rs.getBigDecimal("tongtien")%> đ</td>

<td>

<%
String tt = rs.getString("trangthai");

String mau="";
String text="";

if("choduyet".equals(tt)){
    mau="#f1c40f";
    text="Chờ duyệt";
}
else if("dangiao".equals(tt)){
    mau="#3498db";
    text="Đang giao";
}
else if("dagiao".equals(tt)){
    mau="#2ecc71";
    text="Đã giao";
}
else if("huy".equals(tt)){
    mau="#e74c3c";
    text="Hủy";
}
%>

<span style="
padding:6px 12px;
border-radius:12px;
background:<%=mau%>;
color:white;
font-size:13px;
display:inline-block;
">

<%=text%>

</span>

<br><br>

<button class="glass-btn"
onclick="openStatus(<%=rs.getInt("id")%>)">
Cập nhật
</button>

</td>

<td><%=rs.getTimestamp("ngaydat")%></td>

<td>

<button class="glass-btn"
onclick="openEdit(<%=rs.getInt("id")%>,<%=rs.getBigDecimal("tongtien")%>)">
Sửa
</button>

<a href="orders.jsp?xoa=<%=rs.getInt("id")%>">

<button class="glass-btn delete-btn" type="button">
Xóa
</button>

</a>

</td>

</tr>

<% } %>

</table>

</div>


<!-- POPUP THÊM -->

<div class="popup" id="addPopup">

<div class="popup-content">

<span class="close" onclick="closePopup('addPopup')">×</span>

<h3>Thêm đơn</h3>

<form method="post">

<select name="khachhang_id">

<%

PreparedStatement psk = conn.prepareStatement("SELECT * FROM khachhang");
ResultSet rsk = psk.executeQuery();

while(rsk.next()){

%>

<option value="<%=rsk.getInt("id")%>">
<%=rsk.getString("ten")%>
</option>

<% } %>

</select>

<input type="number" name="tongtien" placeholder="Tổng tiền" required>

<br><br>

<button class="glass-btn" name="them">
Thêm
</button>

</form>

</div>

</div>


<!-- POPUP TRẠNG THÁI -->

<div class="popup" id="statusPopup">

<div class="popup-content">

<span class="close" onclick="closePopup('statusPopup')">×</span>

<h3>Cập nhật trạng thái</h3>

<form method="post">

<input type="hidden" name="id" id="status_id">

<select name="trangthai">

<option value="choduyet">Chờ duyệt</option>
<option value="dangiao">Đang giao</option>
<option value="dagiao">Đã giao</option>
<option value="huy">Hủy</option>

</select>

<br><br>

<button class="glass-btn" name="capnhat">
Cập nhật
</button>

</form>

</div>

</div>


<!-- POPUP SỬA -->

<div class="popup" id="editPopup">

<div class="popup-content">

<span class="close" onclick="closePopup('editPopup')">×</span>

<h3>Sửa đơn hàng</h3>

<form method="post">

<input type="hidden" name="id" id="edit_id">

<input type="number" name="tongtien" id="edit_tongtien">

<br><br>

<button class="glass-btn" name="sua">
Lưu
</button>

</form>

</div>

</div>


<script>

function openPopup(id){

document.getElementById(id).style.display="flex";

}

function closePopup(id){

document.getElementById(id).style.display="none";

}

function openStatus(id){

document.getElementById("status_id").value=id;

openPopup("statusPopup");

}

function openEdit(id,tong){

document.getElementById("edit_id").value=id;

document.getElementById("edit_tongtien").value=tong;

openPopup("editPopup");

}

</script>