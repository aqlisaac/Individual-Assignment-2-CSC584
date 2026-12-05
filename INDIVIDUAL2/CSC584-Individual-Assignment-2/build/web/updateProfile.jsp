<%-- 
    Document   : update
    Created on : Dec 5, 2026, 1:09:01 PM
    Author     : Administrator
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
    request.setCharacterEncoding("UTF-8");
%>

<sql:setDataSource var="myDatasource"
    driver="org.apache.derby.jdbc.ClientDriver"
    url="jdbc:derby://localhost:1527/StudentProfilesDB"
    user="app"
    password="app"/>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Update Student Profile</title>
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <div class="profile-card" style="max-width: 820px;">
            <div class="profile-header">
                <h2>Update Student Profile</h2>
            </div>

            <c:set var="studentId" value="${param.studentId}"/>
            <c:set var="actionType" value="${param.actionType}"/>

            <c:if test="${actionType == 'update' && not empty studentId && studentId != 'select'}">
                <sql:update var="res" dataSource="${myDatasource}">
                    UPDATE APP.PROFILE
                    SET NAME = ?, PROGRAMME = ?, EMAIL = ?, HOBBIES = ?, INTRODUCTION = ?
                    WHERE STUDENTID = ?
                    <sql:param value="${param.name}"/>
                    <sql:param value="${param.programme}"/>
                    <sql:param value="${param.email}"/>
                    <sql:param value="${param.hobbies}"/>
                    <sql:param value="${param.introduction}"/>
                    <sql:param value="${studentId}"/>
                </sql:update>

                <p style="color: #4a3f35; background: #faf7f2; border-left: 4px solid #b08968; padding: 10px 14px; border-radius: 6px; margin-bottom: 18px;">
                    Student profile <c:out value="${studentId}"/> updated successfully.
                </p>
            </c:if>

            <c:set var="curName" value=""/>
            <c:set var="curProgramme" value=""/>
            <c:set var="curEmail" value=""/>
            <c:set var="curHobbies" value=""/>
            <c:set var="curIntro" value=""/>

            <c:if test="${not empty studentId && studentId != 'select'}">
                <sql:query var="selectedResult" dataSource="${myDatasource}">
                    SELECT STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION
                    FROM APP.PROFILE
                    WHERE STUDENTID = ?
                    <sql:param value="${studentId}"/>
                </sql:query>
                <c:forEach var="srow" items="${selectedResult.rows}">
                    <c:set var="curName" value="${srow.NAME}"/>
                    <c:set var="curProgramme" value="${srow.PROGRAMME}"/>
                    <c:set var="curEmail" value="${srow.EMAIL}"/>
                    <c:set var="curHobbies" value="${srow.HOBBIES}"/>
                    <c:set var="curIntro" value="${srow.INTRODUCTION}"/>
                </c:forEach>
            </c:if>

            <form action="${pageContext.request.contextPath}/updateProfile.jsp" method="post" style="margin-bottom: 24px;">
                <div class="form-group">
                    <label for="studentId">Student ID:</label>
                    <select id="studentId" name="studentId" onchange="this.form.submit()"
                            style="width: 100%; padding: 12px; border: 2px solid #e7dfd5; border-radius: 8px; font-size: 14px; font-family: inherit; background-color: #faf7f2; color: #2c241d;">
                        <option value="select">-- Select Student ID --</option>
                        <sql:query var="idResult" dataSource="${myDatasource}">
                            SELECT STUDENTID FROM APP.PROFILE ORDER BY STUDENTID
                        </sql:query>
                        <c:forEach var="row" items="${idResult.rows}">
                            <c:choose>
                                <c:when test="${row.STUDENTID == studentId}">
                                    <option value="<c:out value='${row.STUDENTID}'/>" selected><c:out value="${row.STUDENTID}"/></option>
                                </c:when>
                                <c:otherwise>
                                    <option value="<c:out value='${row.STUDENTID}'/>"><c:out value="${row.STUDENTID}"/></option>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" value="<c:out value='${curName}'/>" placeholder="e.g., Ali Bin Abu">
                </div>

                <div class="form-group">
                    <label for="programme">Programme:</label>
                    <input type="text" id="programme" name="programme" value="<c:out value='${curProgramme}'/>" placeholder="e.g., CS240">
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<c:out value='${curEmail}'/>" placeholder="e.g., name@gmail.com">
                </div>

                <div class="form-group">
                    <label for="hobbies">Hobbies:</label>
                    <input type="text" id="hobbies" name="hobbies" value="<c:out value='${curHobbies}'/>" placeholder="e.g., Coding, Cycling, Gaming">
                </div>

                <div class="form-group">
                    <label for="introduction">Short Introduction:</label>
                    <textarea id="introduction" name="introduction" rows="3" placeholder="Write a short introduction..."><c:out value="${curIntro}"/></textarea>
                </div>

                <button type="submit" name="actionType" value="update" class="btn-submit" style="margin-top: 12px;">Update Profile</button>
            </form>

            <div class="profile-header">
                <h2>Student Profile Records</h2>
            </div>

            <sql:query var="profileResult" dataSource="${myDatasource}">
                SELECT STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION FROM APP.PROFILE ORDER BY STUDENTID
            </sql:query>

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
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="row" items="${profileResult.rows}">
                            <tr style="border-bottom: 1px solid #f2ede4; color: #2c241d;">
                                <td style="padding: 10px;"><c:out value="${row.STUDENTID}"/></td>
                                <td style="padding: 10px;"><c:out value="${row.NAME}"/></td>
                                <td style="padding: 10px;"><c:out value="${row.PROGRAMME}"/></td>
                                <td style="padding: 10px;"><c:out value="${row.EMAIL}"/></td>
                                <td style="padding: 10px;"><c:out value="${row.HOBBIES}"/></td>
                                <td style="padding: 10px;"><c:out value="${row.INTRODUCTION}"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="profile-footer">
                <a href="ProfileServlet" class="btn-submit">View All Profiles</a>
                <a href="index.html" class="btn-back">Back to Form</a>
            </div>
        </div>
    </body>
</html>