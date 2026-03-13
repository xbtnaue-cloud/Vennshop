<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="menu.jsp" %>
<%@ page import="java.sql.*,util.DBConnection" %>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<%

Connection conn=null;
PreparedStatement ps=null;
ResultSet rs=null;

/* đơn hàng theo tháng */
int[] monthOrders=new int[6];

/* trạng thái đơn */
int dangXuLy=0;
int dangGiao=0;
int daGiao=0;
int daHuy=0;

/* sản phẩm bán chạy */
String bestProduct="Chưa có";

/* lấy dữ liệu */

try{

conn=DBConnection.getConnection();

/* đơn hàng theo tháng */

ps=conn.prepareStatement(
"SELECT MONTH(ngaydat) thang, COUNT(*) tong FROM donhang GROUP BY MONTH(ngaydat)"
);

rs=ps.executeQuery();

while(rs.next()){

int thang=rs.getInt("thang");

if(thang<=6){

monthOrders[thang-1]=rs.getInt("tong");

}

}

/* trạng thái đơn */

ps=conn.prepareStatement(
"SELECT trangthai, COUNT(*) tong FROM donhang GROUP BY trangthai"
);

rs=ps.executeQuery();

while(rs.next()){

String t=rs.getString("trangthai");

if(t.equals("dang xu ly")) dangXuLy=rs.getInt("tong");

if(t.equals("dang giao")) dangGiao=rs.getInt("tong");

if(t.equals("da giao")) daGiao=rs.getInt("tong");

if(t.equals("da huy")) daHuy=rs.getInt("tong");

}

/* sản phẩm bán chạy */

ps=conn.prepareStatement(

"SELECT s.tensp, SUM(ct.soluong) sl "+
"FROM chitietdonhang ct "+
"JOIN sanpham s ON ct.sanpham_id=s.id "+
"GROUP BY s.tensp ORDER BY sl DESC LIMIT 1"

);

rs=ps.executeQuery();

if(rs.next()){

bestProduct=rs.getString("tensp");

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
margin-left:300px;
padding:40px;
}

h2{
margin-bottom:30px;
}

.stats-grid{

display:grid;
grid-template-columns:repeat(4,1fr);
gap:20px;

}

/* liquid glass */

.card{

padding:20px;
border-radius:18px;
background: rgba(255,255,255,0.08);
backdrop-filter: blur(12px);
border:1px solid rgba(255,255,255,0.25);

box-shadow:
0 10px 25px rgba(0,0,0,0.5),
inset 0 1px 1px rgba(255,255,255,0.3);

transition:0.3s;

}

.card:hover{
transform:translateY(-6px);
}

.card h3{
margin-bottom:10px;
}

.card h1{
font-size:26px;
}

/* chart */

.chart-box{

margin-top:30px;
padding:20px;
border-radius:18px;

background: rgba(255,255,255,0.08);

backdrop-filter: blur(12px);

border:1px solid rgba(255,255,255,0.25);

box-shadow:0 10px 25px rgba(0,0,0,0.5);

height:260px;

}

canvas{
max-height:180px;
}

</style>

<div class="content">

<h2>Thống kê</h2>

<div class="stats-grid">

<div class="card">
<h3>Tháng 1</h3>
<h1><%=monthOrders[0]%> đơn hàng</h1>
</div>

<div class="card">
<h3>Tháng 2</h3>
<h1><%=monthOrders[1]%> đơn hàng</h1>
</div>

<div class="card">
<h3>Tháng 3</h3>
<h1><%=monthOrders[2]%> đơn hàng</h1>
</div>

<div class="card">
<h3>Sản phẩm bán chạy</h3>
<h1><%=bestProduct%></h1>
</div>

</div>

<!-- chart đơn hàng -->

<div class="chart-box">

<h3>Biểu đồ đơn hàng theo tháng</h3>

<canvas id="orderChart"></canvas>

</div>

<!-- chart trạng thái -->

<div class="chart-box">

<h3>Trạng thái đơn hàng</h3>

<canvas id="statusChart"></canvas>

</div>

</div>

<script>

/* dữ liệu JSP -> JS */

let monthData=[

<%=monthOrders[0]%>,
<%=monthOrders[1]%>,
<%=monthOrders[2]%>,
<%=monthOrders[3]%>,
<%=monthOrders[4]%>,
<%=monthOrders[5]%>

];

let statusData=[

<%=dangXuLy%>,
<%=dangGiao%>,
<%=daGiao%>,
<%=daHuy%>

];

/* chart đơn hàng */

new Chart(document.getElementById("orderChart"),{

type:"line",

data:{

labels:["T1","T2","T3","T4","T5","T6"],

datasets:[{

label:"Đơn hàng",

data:monthData,

borderColor:"#4CAF50",

backgroundColor:"rgba(76,175,80,0.2)",

tension:0.4

}]

}

});

/* chart trạng thái */

new Chart(document.getElementById("statusChart"),{

type:"pie",

data:{

labels:["Đang xử lý","Đang giao","Đã giao","Đã hủy"],

datasets:[{

data:statusData,

backgroundColor:[

"#FFC107",
"#2196F3",
"#4CAF50",
"#F44336"

]

}]

}

});

</script>