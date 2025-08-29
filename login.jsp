<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
 String err = (String) request.getAttribute("error");
%>
<html>
<head><title>Login</title></head>
<body style="font-family:Arial;background:#f0f3f9;display:flex;justify-content:center;align-items:center;height:100vh;">
  <div style="width:350px;background:#fff;border-radius:14px;padding:26px;box-shadow:0 10px 24px rgba(0,0,0,.12);">
    <h2 style="margin-top:0;color:#1b3358;text-align:center;">Sign In</h2>
    <form method="post" action="LoginServlet">
      <label style="display:block;margin:10px 0 5px;color:#555;">Username</label>
      <input type="text" name="username" required style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;">
      <label style="display:block;margin:15px 0 5px;color:#555;">Password</label>
      <input type="password" name="password" required style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;">
      <button type="submit" style="margin-top:16px;width:100%;padding:10px;border:none;border-radius:8px;background:#2d8cff;color:#fff;font-weight:600;">Login</button>
    </form>
    <% if (err != null) { %>
      <div style="margin-top:12px;color:#c62828;text-align:center;"><%= err %></div>
    <% } %>
  </div>
</body>
</html>
