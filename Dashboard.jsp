<%@ page import="java.util.*,com.leavemanagement.model.User,com.leavemanagement.dao.LeaveDAO,com.leavemanagement.model.Leave" %>
<%
  User user = (User) session.getAttribute("authUser");
  if (user == null || !"EMPLOYEE".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; }
  LeaveDAO dao = new LeaveDAO();
  List<String> notes = dao.getNotifications(user.getId());
  List<Leave> myLeaves = dao.getLeavesForUser(user.getId());
%>
<html>
<head><title>Employee Dashboard</title></head>
<body style="font-family:Arial;background:#f6f8fb;margin:0;">
  <div style="background:#0f3460;color:#fff;padding:16px 24px;">
    <span style="font-size:20px;font-weight:700;">Employee Dashboard</span>
    <span style="float:right;">Hello, <b><%= user.getUsername() %></b></span>
  </div>

  <div style="padding:20px;display:grid;grid-template-columns:1fr 1fr;gap:20px;max-width:1100px;margin:0 auto;">
    <div style="background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Apply Leave</h3>
      <form action="ApplyLeaveServlet" method="post" style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
        <input type="date" name="startDate" required style="padding:10px;border:1px solid #ddd;border-radius:8px;">
        <input type="date" name="endDate" required style="padding:10px;border:1px solid #ddd;border-radius:8px;">
        <input type="text" name="reason" placeholder="Reason" required style="grid-column:1/3;padding:10px;border:1px solid #ddd;border-radius:8px;">
        <button type="submit" style="grid-column:1/3;background:#2d8cff;border:none;color:#fff;padding:10px;border-radius:8px;">Submit</button>
      </form>
      <div style="margin-top:8px;font-size:12px;color:#777;">* Manager approves first, Admin may finalize.</div>
    </div>

    <div style="background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Notifications</h3>
      <ul style="padding-left:18px;">
        <% if (notes.isEmpty()) { %>
          <li style="color:#777;">No notifications</li>
        <% } else { for(String m : notes) { %>
          <li><%= m %></li>
        <% } } %>
      </ul>
    </div>

    <div style="grid-column:1/3;background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">My Leaves</h3>
      <table style="width:100%;border-collapse:collapse;">
        <tr style="background:#e3f2fd;">
          <th style="padding:10px;border:1px solid #eee;">ID</th>
          <th style="padding:10px;border:1px solid #eee;">From</th>
          <th style="padding:10px;border:1px solid #eee;">To</th>
          <th style="padding:10px;border:1px solid #eee;">Reason</th>
          <th style="padding:10px;border:1px solid #eee;">Status</th>
        </tr>
        <% for(Leave l: myLeaves){ %>
          <tr>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getLeaveId() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStartDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getEndDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getReason() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStatus() %></td>
          </tr>
        <% } %>
      </table>
      <div style="margin-top:10px;"><a href="calendar.jsp" style="text-decoration:none;color:#2d8cff;">View Calendar</a></div>
    </div>
  </div>
</body>
</html>

