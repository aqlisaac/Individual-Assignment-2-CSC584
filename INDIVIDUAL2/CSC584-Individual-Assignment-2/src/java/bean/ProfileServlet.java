package bean;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String USER = "app";
    private static final String PASS = "app";

    private Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(URL, USER, PASS);
    }

    private List<String> getDistinctHobbies(Connection conn) throws SQLException {
        Set<String> hobbySet = new LinkedHashSet<>();
        String sql = "SELECT HOBBIES FROM APP.PROFILE WHERE HOBBIES IS NOT NULL";

        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String rawHobbies = rs.getString("HOBBIES");
                if (rawHobbies != null && !rawHobbies.trim().isEmpty()) {
                    String[] parts = rawHobbies.split(",");
                    for (String part : parts) {
                        String cleaned = part.trim();
                        if (!cleaned.isEmpty()) {
                            hobbySet.add(cleaned);
                        }
                    }
                }
            }
        }
        return new ArrayList<>(hobbySet);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String keyword = request.getParameter("keyword");
        String hobby = request.getParameter("hobby");
        List<ProfileBean> profiles = new ArrayList<>();
        List<String> params = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION FROM APP.PROFILE WHERE 1=1"
        );

        boolean searching = "search".equalsIgnoreCase(action) && keyword != null && !keyword.trim().isEmpty();
        if (searching) {
            String[] terms = keyword.trim().toLowerCase().split("[,\\s]+");
            for (String rawTerm : terms) {
                String term = rawTerm.trim();
                if (!term.isEmpty()) {
                    String pattern = "%" + term + "%";
                    sql.append(" AND (LOWER(STUDENTID) LIKE ? OR LOWER(NAME) LIKE ? OR LOWER(HOBBIES) LIKE ?)");
                    params.add(pattern);
                    params.add(pattern);
                    params.add(pattern);
        }
    }
}

        boolean filteringHobby = hobby != null && !hobby.trim().isEmpty() && !"all".equalsIgnoreCase(hobby.trim());
        if (filteringHobby) {
            sql.append(" AND LOWER(HOBBIES) LIKE ?");
            params.add("%" + hobby.trim().toLowerCase() + "%");
        }

        sql.append(" ORDER BY STUDENTID");

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("STUDENTID"));
                    p.setName(rs.getString("NAME"));
                    p.setProgramme(rs.getString("PROGRAMME"));
                    p.setEmail(rs.getString("EMAIL"));
                    p.setHobbies(rs.getString("HOBBIES"));
                    p.setIntroduction(rs.getString("INTRODUCTION"));
                    profiles.add(p);
                }
            }

            request.setAttribute("profiles", profiles);
            request.setAttribute("availableHobbies", getDistinctHobbies(conn));
            request.setAttribute("keyword", keyword);
            request.setAttribute("hobby", hobby);
            RequestDispatcher rd = request.getRequestDispatcher("viewProfiles.jsp");
            rd.forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            request.setAttribute("keyword", keyword);
            request.setAttribute("hobby", hobby);
            RequestDispatcher rd = request.getRequestDispatcher("viewProfiles.jsp");
            rd.forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String selfIntro = request.getParameter("selfIntro");

        ProfileBean p = new ProfileBean();
        p.setStudentID(studentId);
        p.setName(name);
        p.setProgramme(programme);
        p.setEmail(email);
        p.setHobbies(hobbies);
        p.setIntroduction(selfIntro);

        String sql = "INSERT INTO APP.PROFILE (STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, p.getStudentID());
            ps.setString(2, p.getName());
            ps.setString(3, p.getProgramme());
            ps.setString(4, p.getEmail());
            ps.setString(5, p.getHobbies());
            ps.setString(6, p.getIntroduction());
            ps.executeUpdate();

            // Set both bean and individual EL attributes so profile.jsp works cleanly
            request.setAttribute("profile", p);
            request.setAttribute("studentId", studentId);
            request.setAttribute("name", name);
            request.setAttribute("programme", programme);
            request.setAttribute("email", email);
            request.setAttribute("hobbies", hobbies);
            request.setAttribute("selfIntro", selfIntro);

            RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
            rd.forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            request.setAttribute("errorMessage", "Could not save profile: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("index.html");
            rd.forward(request, response);
        }
    }
}