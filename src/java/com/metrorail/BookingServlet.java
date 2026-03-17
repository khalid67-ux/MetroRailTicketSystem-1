package com.metrorail;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private final String dbURL = "jdbc:mysql://localhost:3306/metrorail";
    private final String dbUser = "root";
    private final String dbPass = "khalid";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String from = request.getParameter("from_station");
        String to = request.getParameter("to_station");

        int fare = 0;

        try {

            String[] stations = {
                "Uttara North","Uttara Center","Uttara South","Pallabi",
                "Mirpur 11","Mirpur 10","Kazipara","Shewrapara",
                "Agargaon","Farmgate","Karwan Bazar","Shahbagh",
                "Dhaka University","Bangladesh Secretariat","Motijheel"
            };

            int fromIndex = 0;
            int toIndex = 0;

            for(int i=0;i<stations.length;i++){

                if(stations[i].equals(from)){
                    fromIndex = i;
                }

                if(stations[i].equals(to)){
                    toIndex = i;
                }
            }

            int distance = Math.abs(fromIndex - toIndex);

            fare = distance * 10;

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            String query = "INSERT INTO tickets(name,from_station,to_station,fare) VALUES(?,?,?,?)";

            PreparedStatement ps = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);

            ps.setString(1,name);
            ps.setString(2,from);
            ps.setString(3,to);
            ps.setInt(4,fare);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();

            int ticketId = 0;

            if(rs.next()){
                ticketId = rs.getInt(1);
            }

            String date = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss")
                    .format(new java.util.Date());

            response.sendRedirect(
            "payment.jsp?id="+ticketId+
            "&name="+name+
            "&from="+from+
            "&to="+to+
            "&fare="+fare+
            "&date="+date
            );

            conn.close();

        } catch(Exception e){
            e.printStackTrace();
        }
    }
}