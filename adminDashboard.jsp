<%@ page import="java.util.*,com.leavemanagement.model.User,com.leavemanagement.dao.LeaveDAO,com.leavemanagement.model.Leave" %>
<%
  User admin = (User) session.getAttribute("authUser");
  if (admin == null || !"ADMIN".equals(admin.getRole())) { response.sendRedirect("login.jsp"); return; }
  LeaveDAO dao = new LeaveDAO();
  List<Leave> pendingForAdmin = dao.getPendingManagerApprovedForAdmin(); // Manager-approved awaiting Admin
  List<Leave> allLeaves = dao.getAllLeaves();
%>
<html>
<head><title>Admin Dashboard</title></head>
<body style="font-family:Arial;background:#f6f8fb;margin:0;">
  <div style="background:#0f3460;color:#fff;padding:16px 24px;">
    <span style="font-size:20px;font-weight:700;">Admin Dashboard</span>
    <span style="float:right;">Hello, <b><%= admin.getUsername() %></b></span>
  </div>

  <div style="max-width:1150px;margin:20px auto;">
    <div style="background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">Manager-Approved Requests (Pending Final Decision)</h3>
      <table style="width:100%;border-collapse:collapse;">
        <tr style="background:#e3f2fd;">
          <th style="padding:10px;border:1px solid #eee;">ID</th>
          <th style="padding:10px;border:1px solid #eee;">Applicant</th>
          <th style="padding:10px;border:1px solid #eee;">From</th>
          <th style="padding:10px;border:1px solid #eee;">To</th>
          <th style="padding:10px;border:1px solid #eee;">Reason</th>
          <th style="padding:10px;border:1px solid #eee;">Status</th>
          <th style="padding:10px;border:1px solid #eee;">Action</th>
        </tr>
        <% for(Leave l : pendingForAdmin){ %>
          <tr style="text-align:center;background:#f1f8e9;">
            <td style="padding:10px;border:1px solid #eee;"><%= l.getLeaveId() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getApplicantUsername() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStartDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getEndDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getReason() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStatus() %></td>
            <td style="padding:10px;border:1px solid #eee;">
              <form action="AdminActionServlet" method="post" style="display:inline;">
                <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>">
                <button name="action" value="approve" style="background:#2e7d32;color:#fff;border:none;padding:6px 10px;border-radius:6px;">Approve</button>
              </form>
              <form action="AdminActionServlet" method="post" style="display:inline;">
                <input type="hidden" name="leaveId" value="<%= l.getLeaveId() %>">
                <button name="action" value="reject" style="background:#c62828;color:#fff;border:none;padding:6px 10px;border-radius:6px;">Reject</button>
              </form>
            </td>
          </tr>
        <% } %>
      </table>
    </div>

    <div style="margin-top:20px;background:#fff;border-radius:12px;box-shadow:0 8px 20px rgba(0,0,0,.08);padding:16px;">
      <h3 style="margin-top:0;color:#1b3358;">All Leave Requests</h3>
      <table style="width:100%;border-collapse:collapse;">
        <tr style="background:#e3f2fd;">
          <th style="padding:10px;border:1px solid #eee;">ID</th>
          <th style="padding:10px;border:1px solid #eee;">Applicant</th>
          <th style="padding:10px;border:1px solid #eee;">From</th>
          <th style="padding:10px;border:1px solid #eee;">To</th>
          <th style="padding:10px;border:1px solid #eee;">Status</th>
        </tr>
        <% for(Leave l : allLeaves){ %>
          <tr style="text-align:center;background:
            <%= "ADMIN_REJECTED".equals(l.getStatus()) ? "#ffcdd2" :
                "ADMIN_APPROVED".equals(l.getStatus()) ? "#c8e6c9" :
                "MANAGER_APPROVED".equals(l.getStatus()) ? "#e8f5e9" :
                "MANAGER_REJECTED".equals(l.getStatus()) ? "#ffebee" : "#fff" %>;">
            <td style="padding:10px;border:1px solid #eee;"><%= l.getLeaveId() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getApplicantUsername() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStartDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getEndDate() %></td>
            <td style="padding:10px;border:1px solid #eee;"><%= l.getStatus() %></td>
          </tr>
        <% } %>
      </table>
    </div>
  </div>
</body>
</html>

