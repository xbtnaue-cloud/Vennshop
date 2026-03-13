<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="menu.jsp" %>
<%@ page import="java.sql.*,util.DBConnection" %>

<%
Connection conn = null;
PreparedStatement ps;
ResultSet rs;

int tongSanPham = 0;
int tongDonHang = 0;
int tongKhachHang = 0;
int doanhThu = 0;

int[] doanhThuThang = new int[6];
int[] donHangThang = new int[6];

try{

conn = DBConnection.getConnection();

/* tổng sản phẩm */

ps = conn.prepareStatement("SELECT COUNT(*) FROM sanpham");
rs = ps.executeQuery();
if(rs.next()){
tongSanPham = rs.getInt(1);
}

/* tổng đơn hàng */

ps = conn.prepareStatement("SELECT COUNT(*) FROM donhang");
rs = ps.executeQuery();
if(rs.next()){
tongDonHang = rs.getInt(1);
}

/* tổng khách hàng */

ps = conn.prepareStatement("SELECT COUNT(*) FROM khachhang");
rs = ps.executeQuery();
if(rs.next()){
tongKhachHang = rs.getInt(1);
}

/* tổng doanh thu */

ps = conn.prepareStatement("SELECT IFNULL(SUM(tongtien),0) FROM donhang");
rs = ps.executeQuery();
if(rs.next()){
doanhThu = rs.getInt(1);
}

/* doanh thu theo tháng */

ps = conn.prepareStatement(
"SELECT MONTH(ngaydat) thang, SUM(tongtien) tong FROM donhang GROUP BY MONTH(ngaydat)"
);

rs = ps.executeQuery();

while(rs.next()){
int thang = rs.getInt("thang");
if(thang<=6){
doanhThuThang[thang-1] = rs.getInt("tong");
}
}

/* đơn hàng theo tháng */

ps = conn.prepareStatement(
"SELECT MONTH(ngaydat) thang, COUNT(*) tong FROM donhang GROUP BY MONTH(ngaydat)"
);

rs = ps.executeQuery();

while(rs.next()){
int thang = rs.getInt("thang");
if(thang<=6){
donHangThang[thang-1] = rs.getInt("tong");
}
}

}catch(Exception e){
out.println(e);
}

%>

<style>

body{
background:linear-gradient(120deg,#0f2027,#203a43,#2c5364);
font-family:Arial;
color:white;
margin:0;
}

.content{
margin-left:300px;
padding:40px;
}

.content h2{
margin-bottom:30px;
font-weight:600;
}

/* grid card */

.dashboard-grid{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:25px;

}

/* card */

.card{

padding:28px;

border-radius:24px;

background:rgba(255,255,255,0.07);

backdrop-filter:blur(25px);

border:1px solid rgba(255,255,255,0.25);

box-shadow:
0 20px 60px rgba(0,0,0,0.7),
inset 0 1px 1px rgba(255,255,255,0.4);

text-align:center;

transition:0.3s;

position:relative;

}

.card:hover{

transform:translateY(-6px) scale(1.02);

}

.card p{

opacity:0.8;

margin-bottom:10px;

}

.card h3{

font-size:32px;

margin:0;

font-weight:600;

}

/* chart layout */

.chart-container{

display:grid;

grid-template-columns:1fr 1fr;

gap:30px;

margin-top:40px;

}

.chart-box{

padding:25px;

border-radius:22px;

background:rgba(255,255,255,0.08);

backdrop-filter:blur(20px);

border:1px solid rgba(255,255,255,0.25);

box-shadow:0 20px 60px rgba(0,0,0,0.6);

}

.chart-box h3{

margin-bottom:20px;

font-weight:500;

}

/* responsive */

@media(max-width:900px){

.chart-container{
grid-template-columns:1fr;
}

}

</style>

<div class="content">

<h2>Tổng quan hệ thống</h2>

<div class="dashboard-grid">

<div class="card">
<p>📦 Tổng sản phẩm</p>
<h3><%=tongSanPham%></h3>
</div>

<div class="card">
<p>🧾 Tổng đơn hàng</p>
<h3><%=tongDonHang%></h3>
</div>

<div class="card">
<p>👥 Khách hàng</p>
<h3><%=tongKhachHang%></h3>
</div>

<div class="card">
<p>💰 Doanh thu</p>
<h3><%=String.format("%,d",doanhThu)%> đ</h3>
</div>

</div>

<div class="chart-container">

<div class="chart-box">
<h3>Doanh thu theo tháng</h3>
<canvas id="revenueChart"></canvas>
</div>

<div class="chart-box">
<h3>Đơn hàng theo tháng</h3>
<canvas id="orderChart"></canvas>
</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

let doanhThu = [
<%=doanhThuThang[0]%>,
<%=doanhThuThang[1]%>,
<%=doanhThuThang[2]%>,
<%=doanhThuThang[3]%>,
<%=doanhThuThang[4]%>,
<%=doanhThuThang[5]%>
];

let donHang = [
<%=donHangThang[0]%>,
<%=donHangThang[1]%>,
<%=donHangThang[2]%>,
<%=donHangThang[3]%>,
<%=donHangThang[4]%>,
<%=donHangThang[5]%>
];

/* chart doanh thu */

new Chart(document.getElementById('revenueChart'),{

type:'line',

data:{
labels:['T1','T2','T3','T4','T5','T6'],
datasets:[{
label:'Doanh thu',
data:doanhThu,
borderColor:'#4facfe',
backgroundColor:'rgba(79,172,254,0.2)',
tension:0.4,
fill:true
}]
},

options:{
plugins:{legend:{labels:{color:'white'}}},
scales:{
x:{ticks:{color:'white'}},
y:{ticks:{color:'white'}}
}
}

});

/* chart đơn hàng */

new Chart(document.getElementById('orderChart'),{

type:'bar',

data:{
labels:['T1','T2','T3','T4','T5','T6'],
datasets:[{
label:'Đơn hàng',
data:donHang,
backgroundColor:'#00c6ff'
}]
},

options:{
plugins:{legend:{labels:{color:'white'}}},
scales:{
x:{ticks:{color:'white'}},
y:{ticks:{color:'white'}}
}
}

});

</script>