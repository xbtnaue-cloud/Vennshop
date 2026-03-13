<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="menu.jsp" %>
<%@ page import="java.sql.*,util.DBConnection" %>

<%
Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

double homnay = 0;
double thangnay = 0;
double namnay = 0;

double[] chart = new double[6];

try{

conn = DBConnection.getConnection();

/* doanh thu hôm nay */

ps = conn.prepareStatement(
"SELECT IFNULL(SUM(tongtien),0) FROM donhang WHERE DATE(ngaydat)=CURDATE()"
);

rs = ps.executeQuery();

if(rs.next()){
homnay = rs.getDouble(1);
}

/* doanh thu tháng */

ps = conn.prepareStatement(
"SELECT IFNULL(SUM(tongtien),0) FROM donhang WHERE MONTH(ngaydat)=MONTH(CURDATE()) AND YEAR(ngaydat)=YEAR(CURDATE())"
);

rs = ps.executeQuery();

if(rs.next()){
thangnay = rs.getDouble(1);
}

/* doanh thu năm */

ps = conn.prepareStatement(
"SELECT IFNULL(SUM(tongtien),0) FROM donhang WHERE YEAR(ngaydat)=YEAR(CURDATE())"
);

rs = ps.executeQuery();

if(rs.next()){
namnay = rs.getDouble(1);
}

/* doanh thu chart */

ps = conn.prepareStatement(
"SELECT MONTH(ngaydat) thang, SUM(tongtien) tong FROM donhang GROUP BY MONTH(ngaydat)"
);

rs = ps.executeQuery();

while(rs.next()){

int thang = rs.getInt("thang");

if(thang <= 6){
chart[thang-1] = rs.getDouble("tong");
}

}

}catch(Exception e){
out.println(e);
}
%>

<style>

body{
font-family: Arial;
background: linear-gradient(120deg,#0f2027,#203a43,#2c5364);
color:white;
}

.dashboard{
padding:30px;
margin-left:240px;
display:flex;
flex-direction:column;
align-items:center;
}

h2{
margin-bottom:20px;
}

/* thống kê */

.stats{
display:flex;
gap:20px;
margin-bottom:30px;
}

.stat-card{

width:220px;
padding:15px;
border-radius:16px;

background: rgba(255,255,255,0.08);
backdrop-filter: blur(10px);
border:1px solid rgba(255,255,255,0.2);

text-align:center;
}

.stat-card h3{
font-size:22px;
}

/* biểu đồ */

.chart-box{

width:450px;
padding:20px;
border-radius:16px;
margin-bottom:30px;

background: rgba(255,255,255,0.08);
backdrop-filter: blur(10px);

border:1px solid rgba(255,255,255,0.2);

}

canvas{
max-width:100%;
}

/* bảng */

.table-box{

width:650px;
padding:20px;
border-radius:18px;

background: rgba(255,255,255,0.08);
backdrop-filter: blur(10px);

border:1px solid rgba(255,255,255,0.2);

}

table{
width:100%;
border-collapse:collapse;
}

th,td{
padding:10px;
text-align:left;
}

th{
border-bottom:1px solid rgba(255,255,255,0.2);
}

</style>

<div class="dashboard">

<h2>Báo cáo doanh thu</h2>

<!-- thống kê -->

<div class="stats">

<div class="stat-card">
<p>Doanh thu hôm nay</p>
<h3><%=String.format("%,.0f",homnay)%> đ</h3>
</div>

<div class="stat-card">
<p>Doanh thu tháng này</p>
<h3><%=String.format("%,.0f",thangnay)%> đ</h3>
</div>

<div class="stat-card">
<p>Doanh thu năm nay</p>
<h3><%=String.format("%,.0f",namnay)%> đ</h3>
</div>

</div>

<!-- biểu đồ -->

<div class="chart-box">

<h3>Biểu đồ doanh thu theo tháng</h3>

<canvas id="revenueChart"></canvas>

</div>

<!-- đơn hàng -->

<div class="table-box">

<h3>Đơn hàng gần đây</h3>

<table>

<tr>
<th>Mã đơn</th>
<th>Khách hàng</th>
<th>Ngày</th>
<th>Tổng tiền</th>
</tr>

<%

try{

ps = conn.prepareStatement(

"SELECT d.id, k.ten, d.ngaydat, d.tongtien " +
"FROM donhang d " +
"JOIN khachhang k ON d.khachhang_id = k.id " +
"ORDER BY d.ngaydat DESC LIMIT 5"

);

rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>DH<%=rs.getInt("id")%></td>

<td><%=rs.getString("ten")%></td>

<td><%=rs.getTimestamp("ngaydat")%></td>

<td><%=String.format("%,.0f",rs.getDouble("tongtien"))%> đ</td>

</tr>

<%

}

}catch(Exception e){
out.println(e);
}

%>

</table>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

let dataDoanhThu = [

<%=chart[0]%>,
<%=chart[1]%>,
<%=chart[2]%>,
<%=chart[3]%>,
<%=chart[4]%>,
<%=chart[5]%>

];

const ctx = document.getElementById('revenueChart');

new Chart(ctx,{

type:'line',

data:{

labels:['T1','T2','T3','T4','T5','T6'],

datasets:[{

label:'Doanh thu',

data:dataDoanhThu,

borderWidth:2,

tension:0.4,

borderColor:'#4CAF50',

backgroundColor:'rgba(76,175,80,0.2)',

fill:true

}]

}

});

</script>