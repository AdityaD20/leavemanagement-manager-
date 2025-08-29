<%@ page import="java.util.*,java.time.*,java.time.format.DateTimeFormatter,com.leavemanagement.model.User,com.leavemanagement.dao.LeaveDAO,com.leavemanagement.model.Leave" %>
<%
  User user = (User) session.getAttribute("authUser");
  if (user == null || !"MANAGER".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; }

  LeaveDAO dao = new LeaveDAO();
  List<Leave> teamLeaves = dao.getLeavesForManager(user.getId());
  List<String> notes = dao.getNotifications(user.getId());
  String today = LocalDate.now().toString();
  int onLeaveCount = dao.countTeamLeavesToday(user.getId(), today);
%>
<html>
<head><title>Manager Dashboard</title></head>
<body style="font-family:Arial;background:#f6f8fb;margin:0;">
  <div style="background:#0f3460;color:#fff;padding:16px 24px;">
    <span style="font-size:20px;font-weight:700;">Manager Dashboard</span>
    <span style="float:right;">Hello, <b><%= user.getUsername() %></b></span>
  </div>

  <div style="max-width:1150px;margin:20px auto;display:grid;grid-template-columns:1fr 1fr;gap:20px;">
    <!-- Quick Stats -->
    <div style="background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Team Today</h3>
      <div style="font-size:42px;color:#2d8cff;font-weight:800;"><%= onLeaveCount %></div>
      <div style="color:#666;">Employees already on leave today</div>
    </div>

    <!-- Notifications -->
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

    <!-- Apply Leave (Manager) -->
    <div style="background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Apply Leave (Manager)</h3>
      <form action="ApplyLeaveServlet" method="post" style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
        <input type="date" name="startDate" required style="padding:10px;border:1px solid #ddd;border-radius:8px;">
        <input type="date" name="endDate" required style="padding:10px;border:1px solid #ddd;border-radius:8px;">
        <input type="text" name="reason" placeholder="Reason" required style="grid-column:1/3;padding:10px;border:1px solid #ddd;border-radius:8px;">
        <button type="submit" style="grid-column:1/3;background:#2d8cff;border:none;color:#fff;padding:10px;border-radius:8px;">Submit</button>
      </form>
      <div style="margin-top:8px;font-size:12px;color:#777;">* Admin will approve manager leaves.</div>
    </div>

    <!-- Team Leave Requests Table -->
    <div style="grid-column:1/3;background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Team Leave Requests</h3>
      <table style="width:100%;border-collapse:collapse;">
        <tr style="background:#e3f2fd;">
          <th style="padding:10px;border:1px solid #eee;">ID</th>
          <th style="padding:10px;border:1px solid #eee;">Employee</th>
          <th style="padding:10px;border:1px solid #eee;">From</th>
          <th style="padding:10px;border:1px solid #eee;">To</th>
          <th style="padding:10px;border:1px solid #eee;">Reason</th>
          <th style="padding:10px;border:1px solid #eee;">Status</th>
          <th style="padding:10px;border:1px solid #eee;">Action</th>
        </tr>
        <% for(Leave l : teamLeaves){ %>
          <tr style="text-align:center;">
            <td style="padding:10px;border:1px solid #eee;"><%= l.getLeaveId() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getApplicantUsername() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStartDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getEndDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getReason() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStatus() %></td>
            <td style="padding:10px;border:1px solid #eee;">
              <form action="ManagerActionServlet" method="post" style="display:inline;">
                <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>">
                <button name="action" value="approve" style="background:#43a047;color:#fff;border:none;padding:6px 10px;border-radius:6px;">Approve</button>
              </form>
              <form action="ManagerActionServlet" method="post" style="display:inline;">
                <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>">
                <button name="action" value="reject" style="background:#e53935;color:#fff;border:none;padding:6px 10px;border-radius:6px;">Reject</button>
              </form>
            </td>
          </tr>
        <% } %>
      </table>
      <div style="margin-top:10px;"><a href="calendar.jsp" style="text-decoration:none;color:#2d8cff;">View Calendar</a></div>
    </div>
  </div>
</body>
</html>