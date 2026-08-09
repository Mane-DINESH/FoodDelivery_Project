<%@page import="java.util.List"%>
<%@page import="dao.OrderDAO"%>
<%@page import="model.Order"%>
<%@page import="model.DeliveryBoy"%>

<%
DeliveryBoy deliveryBoy = (DeliveryBoy) session.getAttribute("deliveryBoy");

if(deliveryBoy == null){
    response.sendRedirect("../login.jsp");
    return;
}

OrderDAO orderDAO = new OrderDAO();

List<Order> orders = orderDAO.getOrdersByDeliveryBoy(
        deliveryBoy.getDeliveryBoyId());

int totalOrders = orders.size();

int pending = 0;
int delivered = 0;

for(Order o : orders){

    if("Pending".equalsIgnoreCase(o.getOrderStatus())){
        pending++;
    }

    if("Delivered".equalsIgnoreCase(o.getOrderStatus())){
        delivered++;
    }
}

int inProgress = totalOrders - pending - delivered;
if(inProgress < 0) inProgress = 0;

String initials = "D";
if(deliveryBoy.getFullName() != null && deliveryBoy.getFullName().trim().length() > 0){
    String[] parts = deliveryBoy.getFullName().trim().split("\\s+");
    initials = parts[0].substring(0,1).toUpperCase();
    if(parts.length > 1){
        initials += parts[parts.length-1].substring(0,1).toUpperCase();
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Delivery Boy Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root{
    --primary: #ff5722;
    --primary-dark: #e64a19;
    --primary-light: #fff1ec;
    --ink: #1f2430;
    --muted: #8a90a2;
    --bg: #f4f6fb;
    --card-border: #edf0f6;
    --success: #16a34a;
    --success-bg: #e9f9ef;
    --warning: #d97706;
    --warning-bg: #fff6e6;
    --info: #2563eb;
    --info-bg: #eaf1ff;
}

*{ box-sizing: border-box; }

body{
    background: var(--bg);
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    color: var(--ink);
}

/* Topbar */
.topbar{
    background: #fff;
    border-bottom: 1px solid var(--card-border);
    position: sticky;
    top: 0;
    z-index: 100;
}

.topbar-inner{
    max-width: 1200px;
    margin: 0 auto;
    padding: 14px 20px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
}

.brand{
    display: flex;
    align-items: center;
    gap: 12px;
}

.brand-icon{
    width: 42px;
    height: 42px;
    border-radius: 12px;
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
    font-size: 20px;
    flex-shrink: 0;
}

.brand-text h5{
    margin: 0;
    font-weight: 700;
    font-size: 16px;
    line-height: 1.2;
}

.brand-text small{
    color: var(--muted);
    font-size: 12.5px;
}

.avatar{
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: var(--primary-light);
    color: var(--primary-dark);
    font-weight: 700;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 14px;
    flex-shrink: 0;
}

.user-chip{
    display: flex;
    align-items: center;
    gap: 10px;
}

.btn-logout{
    background: #fff;
    border: 1px solid #f1c6bb;
    color: var(--primary-dark);
    font-weight: 600;
    font-size: 13.5px;
    padding: 8px 16px;
    border-radius: 10px;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: all .15s ease;
}
.btn-logout:hover{
    background: var(--primary);
    color: #fff;
    border-color: var(--primary);
}

/* Page container */
.page{
    max-width: 1200px;
    margin: 0 auto;
    padding: 28px 20px 60px;
}

.section-title{
    font-weight: 700;
    font-size: 18px;
    margin-bottom: 2px;
}

.section-sub{
    color: var(--muted);
    font-size: 13.5px;
    margin-bottom: 18px;
}

/* Stat cards */
.stat-card{
    background: #fff;
    border: 1px solid var(--card-border);
    border-radius: 16px;
    padding: 20px;
    display: flex;
    align-items: center;
    gap: 16px;
    height: 100%;
    transition: transform .15s ease, box-shadow .15s ease;
}
.stat-card:hover{
    transform: translateY(-3px);
    box-shadow: 0 12px 24px rgba(20,20,43,.06);
}

.stat-icon{
    width: 52px;
    height: 52px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
    flex-shrink: 0;
}

.stat-icon.total{ background: var(--primary-light); color: var(--primary-dark); }
.stat-icon.pending{ background: var(--warning-bg); color: var(--warning); }
.stat-icon.progress{ background: var(--info-bg); color: var(--info); }
.stat-icon.delivered{ background: var(--success-bg); color: var(--success); }

.stat-label{
    color: var(--muted);
    font-size: 13px;
    font-weight: 500;
    margin-bottom: 2px;
}

.stat-value{
    font-size: 26px;
    font-weight: 800;
    line-height: 1;
}

/* Card panels */
.panel{
    background: #fff;
    border: 1px solid var(--card-border);
    border-radius: 16px;
    padding: 22px;
    margin-top: 24px;
}

.panel-header{
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 16px;
    flex-wrap: wrap;
    gap: 10px;
}

.panel-title{
    font-weight: 700;
    font-size: 16.5px;
    display: flex;
    align-items: center;
    gap: 8px;
    margin: 0;
}
.panel-title i{ color: var(--primary); }

.badge-count{
    background: var(--primary-light);
    color: var(--primary-dark);
    font-weight: 700;
    font-size: 12.5px;
    padding: 5px 12px;
    border-radius: 20px;
}

/* Table */
.table-wrap{
    overflow-x: auto;
}

table.orders-table{
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    min-width: 720px;
}

table.orders-table thead th{
    background: #f8f9fc;
    color: var(--muted);
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: .04em;
    font-weight: 700;
    padding: 12px 14px;
    border-bottom: 1px solid var(--card-border);
    white-space: nowrap;
}

table.orders-table tbody td{
    padding: 14px;
    border-bottom: 1px solid var(--card-border);
    font-size: 14px;
    vertical-align: middle;
}

table.orders-table tbody tr:last-child td{
    border-bottom: none;
}

table.orders-table tbody tr:hover{
    background: #fafbfd;
}

.order-id{
    font-weight: 700;
    color: var(--ink);
}

.status-pill{
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 12.5px;
    font-weight: 700;
    white-space: nowrap;
}
.status-pill i{ font-size: 8px; }

.status-pending{ background: var(--warning-bg); color: var(--warning); }
.status-delivered{ background: var(--success-bg); color: var(--success); }
.status-other{ background: var(--info-bg); color: var(--info); }

.action-btns{
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
}

.btn-action{
    font-size: 12.5px;
    font-weight: 600;
    padding: 6px 13px;
    border-radius: 8px;
    border: none;
}

.btn-view{
    background: var(--info-bg);
    color: var(--info);
}
.btn-view:hover{ background: var(--info); color: #fff; }

.btn-delivered{
    background: var(--success-bg);
    color: var(--success);
}
.btn-delivered:hover{ background: var(--success); color: #fff; }

.btn-Outdelivery{
    background: var(--warning-bg);
    color: var(--warning);
}
.btn-Outdelivery:hover{ background: var(--warning); color: #fff; }

.empty-state{
    text-align: center;
    padding: 40px 20px;
    color: var(--muted);
}
.empty-state i{
    font-size: 36px;
    color: #d7dbe6;
    margin-bottom: 10px;
    display: block;
}

/* Profile */
.profile-grid{
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 16px;
}

.profile-item{
    background: #f8f9fc;
    border-radius: 12px;
    padding: 14px 16px;
}

.profile-item .label{
    color: var(--muted);
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: .03em;
    font-weight: 700;
    margin-bottom: 4px;
}

.profile-item .value{
    font-weight: 600;
    font-size: 14.5px;
    word-break: break-word;
}

.status-tag{
    display: inline-block;
    padding: 4px 12px;
    border-radius: 20px;
    font-size: 12.5px;
    font-weight: 700;
    background: var(--success-bg);
    color: var(--success);
}

/* Responsive tweaks */
@media (max-width: 767px){
    .page{ padding: 20px 14px 50px; }
    .stat-card{ padding: 16px; }
    .stat-value{ font-size: 22px; }
    .brand-text h5{ font-size: 14.5px; }
    .panel{ padding: 16px; }
    .topbar-inner{ padding: 12px 14px; }
}

@media (max-width: 991px){
    .col-stat{ margin-bottom: 16px; }
}
</style>
</head>

<body>

<div class="topbar">
    <div class="topbar-inner">
        <div class="brand">
            <div class="brand-icon"><i class="bi bi-truck"></i></div>
            <div class="brand-text">
                <h5>Delivery Dashboard</h5>
                <small>Manage your assigned orders</small>
            </div>
        </div>

        <div class="d-flex align-items-center gap-3">
            <div class="user-chip d-none d-sm-flex">
                <div class="avatar"><%=initials%></div>
                <div>
                    <div style="font-weight:600;font-size:13.5px;line-height:1.2;">
                        <%=deliveryBoy.getFullName()%>
                    </div>
                    <small class="text-muted" style="font-size:11.5px;">Delivery Partner</small>
                </div>
            </div>
            <a href="./index.jsp" class="btn-logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</div>

<div class="page">

    <div class="section-title">Welcome back, <%=deliveryBoy.getFullName()%> 👋</div>
    <div class="section-sub">Here's a quick overview of your delivery activity.</div>

    <div class="row g-3">
        <div class="col-6 col-lg-3 col-stat">
            <div class="stat-card">
                <div class="stat-icon total"><i class="bi bi-box-seam"></i></div>
                <div>
                    <div class="stat-label">Total Orders</div>
                    <div class="stat-value"><%=totalOrders%></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 col-stat">
            <div class="stat-card">
                <div class="stat-icon pending"><i class="bi bi-hourglass-split"></i></div>
                <div>
                    <div class="stat-label">Pending</div>
                    <div class="stat-value"><%=pending%></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 col-stat">
            <div class="stat-card">
                <div class="stat-icon progress"><i class="bi bi-arrow-repeat"></i></div>
                <div>
                    <div class="stat-label">In Progress</div>
                    <div class="stat-value"><%=inProgress%></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3 col-stat">
            <div class="stat-card">
                <div class="stat-icon delivered"><i class="bi bi-check2-circle"></i></div>
                <div>
                    <div class="stat-label">Delivered</div>
                    <div class="stat-value"><%=delivered%></div>
                </div>
            </div>
        </div>
    </div>

    <div class="panel">
        <div class="panel-header">
            <h4 class="panel-title"><i class="bi bi-list-check"></i> Assigned Orders</h4>
            <span class="badge-count"><%=totalOrders%> total</span>
        </div>

        <% if(totalOrders == 0){ %>
            <div class="empty-state">
                <i class="bi bi-inbox"></i>
                No orders assigned to you yet.
            </div>
        <% } else { %>
        <div class="table-wrap">
            <table class="orders-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Address</th>
                          <th>Mobile Number</th>
                        <th>Total</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                for(Order order : orders){
                    String status = order.getOrderStatus() == null ? "" : order.getOrderStatus();
                    String pillClass = "status-other";
                    if("Pending".equalsIgnoreCase(status)) pillClass = "status-pending";
                    else if("Delivered".equalsIgnoreCase(status)) pillClass = "status-delivered";
                %>
                    <tr>
                        <td class="order-id">#<%=order.getOrderId()%></td>
                        <td><%=order.getCustomerName()%></td>
                        <td><%=order.getAddress()%></td>
                          <td><%=order.getMobile()%></td>
                        <td>&#8377;<%=order.getTotalAmount()%></td>
                        <td>
                            <span class="status-pill <%=pillClass%>">
                                <i class="bi bi-circle-fill"></i> <%=status%>
                            </span>
                        </td>
                        <td>
                            <div class="action-btns">
                              
                              <%--   <a href="./UpdateOrderStatusDeliveryBoyServlet?orderId=<%=order.getOrderId()%>&status=OutForDelivery&deliveryBoyId=<%=deliveryBoy.getDeliveryBoyId()%>"
                                   class="btn btn-action btn-Outdelivery"
                                   onclick="return confirm('Mark this order as Out For Delivery ?');">
                                    <i class="bi bi-check2"></i> Out For Delivery
                                </a> --%>
                                
                                 <%--  <a href="./UpdateOrderStatusDeliveryBoyServlet?orderId=<%=order.getOrderId()%>&status=Delivered&deliveryBoyId=<%=deliveryBoy.getDeliveryBoyId()%>"
                                   class="btn btn-action btn-delivered"
                                   onclick="return confirm('Mark this order as Delivered?');">
                                    <i class="bi bi-check2"></i> Delivered
                                </a> --%>
                                
                 <a href="#"
   class="btn btn-action btn-delivered"
   onclick="return verifyOTP('<%=order.getOrderId()%>',
                             '<%=deliveryBoy.getDeliveryBoyId()%>');">
    <i class="bi bi-check2"></i> Delivered
</a>
                                 
                            </div>
                            
                            
                        </td>
                    </tr>
                <%
                }
                %>
                </tbody>
            </table>
        </div>
        <% } %>
    </div>

    <div class="panel">
        <div class="panel-header">
            <h4 class="panel-title"><i class="bi bi-person-badge"></i> My Profile</h4>
            <span class="status-tag"><%=deliveryBoy.getStatus()%></span>
        </div>

        <div class="profile-grid">
            <div class="profile-item">
                <div class="label">Name</div>
                <div class="value"><%=deliveryBoy.getFullName()%></div>
            </div>

            <div class="profile-item">
                <div class="label">Mobile</div>
                <div class="value"><%=deliveryBoy.getMobile()%></div>
            </div>

            <div class="profile-item">
                <div class="label">Email</div>
                <div class="value"><%=deliveryBoy.getEmail()%></div>
            </div>

            <div class="profile-item">
                <div class="label">Vehicle</div>
                <div class="value"><%=deliveryBoy.getVehicleNumber()%></div>
            </div>
        </div>
    </div>

</div>


<script>
function verifyOTP(orderId, deliveryBoyId) {

    let otp = prompt("Enter Delivery OTP");

    if (otp == null || otp.trim() === "") {
        return false;
    }

    window.location.href =
        "VerifyDeliveryOTPServlet?orderId=" + orderId +
        "&deliveryBoyId=" + deliveryBoyId +
        "&otp=" + encodeURIComponent(otp);

    return false;
}
</script>

</body>
</html>
