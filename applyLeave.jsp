 <%@ page import="com.leavemanagement.model.User" %>
<%
  User user = (User) session.getAttribute("authUser");
  if (user == null) { response.sendRedirect("login.jsp"); return; }
%>
<html>
<head><title>Apply Leave</title></head>
<body style="font-family:Arial;background:#f6f8fb;margin:0;">
  <div style="background:#0f3460;color:#fff;padding:16px 24px;">
    <span style="font-size:20px;font-weight:700;">Apply Leave</span>
    <span style="float:right;">Hello, <b><%= user.getUsername() %></b></span>
  </div>

  <div style="max-width:700px;margin:30px auto;background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:20px;">
    <form action="ApplyLeaveServlet" method="post" style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
      <div>
        <label>Start Date</label>
        <input type="date" name="startDate" required style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;">
      </div>
      <div>
        <label>End Date</label>
        <input type="date" name="endDate" required style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;">
      </div>
      <div style="grid-column:1/3;">
        <label>Reason</label>
        <input type="text" name="reason" required style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;">
      </div>
      <button type="submit" style="grid-column:1/3;background:#2d8cff;border:none;color:#fff;padding:10px;border-radius:8px;">Submit</button>
    </form>
  </div>
</body>
</html>


 