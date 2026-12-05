<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, bean.ProfileBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profiles List</title>
    <link rel="stylesheet" href="CSS/style.css">
</head>
<body>
    <div class="profile-card" style="max-width: 820px;">
        <div class="profile-header">
            <h2>Saved Student Profiles</h2>
        </div>

        <form action="ProfileServlet" method="get" style="display: flex; flex-wrap: wrap; gap: 10px; margin-bottom: 20px;">
            <input type="hidden" name="action" value="search">
            <input type="text" name="keyword"
                   value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>"
                   placeholder="Search by Student ID, Name, or Hobby..."
                   style="flex: 1; min-width: 200px; padding: 10px 12px; border: 2px solid #e7dfd5; border-radius: 8px; background: #faf7f2; color: #2c241d;">

            <%
                String selectedHobby = request.getAttribute("hobby") != null ? (String) request.getAttribute("hobby") : "all";
                List<String> availableHobbies = (List<String>) request.getAttribute("availableHobbies");
            %>
            <select name="hobby"
                    style="padding: 10px 12px; border: 2px solid #e7dfd5; border-radius: 8px; background: #faf7f2; color: #2c241d; font-size: 14px;">
                <option value="all" <%= "all".equalsIgnoreCase(selectedHobby) ? "selected" : "" %>>All Hobbies</option>
                <%
                    if (availableHobbies != null) {
                        for (String h : availableHobbies) {
                            boolean isSelected = h.equalsIgnoreCase(selectedHobby);
                %>
                    <option value="<%= h %>" <%= isSelected ? "selected" : "" %>><%= h %></option>
                <%
                        }
                    }
                %>
            </select>

            <button type="submit" class="btn-submit" style="width: auto; margin-top: 0; padding: 10px 18px;">Search</button>
            <a href="ProfileServlet" class="btn-back" style="width: auto; margin-top: 0; padding: 10px 18px;">All</a>
        </form>

        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (errorMessage != null) {
        %>
            <p style="color: #8a2c17; margin-bottom: 14px;"><%= errorMessage %></p>
        <%
            }
        %>

        <div style="overflow-x: auto;">
            <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
                <thead>
                    <tr style="border-bottom: 2px solid #e7dfd5; color: #7f6e61; text-align: left;">
                        <th style="padding: 10px;">Student ID</th>
                        <th style="padding: 10px;">Name</th>
                        <th style="padding: 10px;">Programme</th>
                        <th style="padding: 10px;">Email</th>
                        <th style="padding: 10px;">Hobbies</th>
                        <th style="padding: 10px;">Introduction</th>
                        <th style="padding: 10px;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
                        if (profiles != null && !profiles.isEmpty()) {
                            for (ProfileBean p : profiles) {
                    %>
                        <tr style="border-bottom: 1px solid #f2ede4; color: #2c241d;">
                            <td style="padding: 10px;"><%= p.getStudentID() %></td>
                            <td style="padding: 10px;"><%= p.getName() %></td>
                            <td style="padding: 10px;"><%= p.getProgramme() %></td>
                            <td style="padding: 10px;"><%= p.getEmail() %></td>
                            <td style="padding: 10px;"><%= p.getHobbies() %></td>
                            <td style="padding: 10px;"><%= p.getIntroduction() %></td>
                            <td style="padding: 10px; white-space: nowrap;">
                                <a href="updateProfile.jsp?studentId=<%= p.getStudentID() %>" style="color: #7f5539; font-weight: bold; text-decoration: none; margin-right: 10px;">Update</a>
                                <a href="deleteProfile.jsp?studentId=<%= p.getStudentID() %>"
                                   onclick="return confirm('Are you sure you want to delete Student ID <%= p.getStudentID() %>?');"
                                   style="color: #8a2c17; font-weight: bold; text-decoration: none;">Delete</a>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="7" style="padding: 14px; text-align: center; color: #7f6e61;">No profiles found.</td>
                        </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <div class="profile-footer">
            <a href="index.html" class="btn-submit">Add New Profile</a>
            <a href="updateProfile.jsp" class="btn-back">Update Profile</a>
            <a href="deleteProfile.jsp" class="btn-back">Delete Profile</a>
        </div>
    </div>
</body>
</html>