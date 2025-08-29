 <%@ page import="java.time.*,java.time.format.DateTimeFormatter,com.leavemanagement.model.User,com.leavemanagement.dao.LeaveDAO" %>
<%
  User user = (User) session.getAttribute("authUser");
  if (user == null) { response.sendRedirect("login.jsp"); return; }

  LocalDate now = LocalDate.now();
  LocalDate first = now.withDayOfMonth(1);
  int length = now.lengthOfMonth();
  DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd");
  LeaveDAO dao = new LeaveDAO();
%>
<html>
<head><title>Calendar</title></head>
<body style="font-family:Arial;background:#f6f8fb;margin:0;">
  <div style="background:#0f3460;color:#fff;padding:16px 24px;">
    <span style="font-size:20px;font-weight:700;">Leave Calendar - <%= now.getMonth() %> <%= now.getYear() %></span>
    <span style="float:right;">User: <b><%= user.getUsername() %></b></span>
  </div>

  <div style="max-width:900px;margin:20px auto;">
    <div style="display:grid;grid-template-columns:repeat(7,1fr);gap:10px;">
      <% 
        int dayOfWeekIndex = first.getDayOfWeek().getValue(); // 1=Mon..7=Sun
        for(int i=1;i<dayOfWeekIndex;i++){ %>
          <div></div>
      <% } 
        for(int d=1; d<=length; d++){
          String dateStr = now.withDayOfMonth(d).format(fmt);
          String status = dao.getStatusForUserOnDate(user.getId(), dateStr);
          String bg = "#fff";
          if (status != null) {
            if ("MANAGER_APPROVED".equals(status)) bg = "#a5d6a7"; // green (manager approved)
            if ("ADMIN_REJECTED".equals(status)) bg = "#ef9a9a"; // red (admin rejected)
            if ("ADMIN_APPROVED".equals(status)) bg = "#c8e6c9"; // light green (final approved)
            if ("PENDING".equals(status)) bg = "#ffe0b2"; // orange
            if ("MANAGER_REJECTED".equals(status))bg = "#ffccbc"; // light red
          }
      %>
        <div style="min-height:80px;background:<%= bg %>;border:1px solid #eee;border-radius:10px;padding:8px;">
          <div style="font-weight:700;"><%= d %></div>
          <div style="font-size:12px;color:#333;"><%= (status==null?"":status) %></div>
        </div>
      <% } %>
    </div>
    <div style="margin-top:14px;color:#666;">
      <b>Legend:</b> Green = Manager Approved, Light Green = Admin Approved, Red = Admin Rejected, Orange = Pending
    </div>
  </div>
</body>
</html>