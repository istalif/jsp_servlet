package view;

import javax.naming.InitialContext;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class ViewBean {
    private static ViewBean instance = new ViewBean();

    public static ViewBean getInstance() {
        return instance;
    }

    public Connection getConnection() throws Exception {
        return ((DataSource) (new InitialContext().lookup("java:comp/env/jdbc/oracle"))).getConnection();
    }

    public ArrayList<View> addList() {
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        ArrayList<View> setList = new ArrayList<View>();
        String sql = "";
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            sql = "select * from emp";
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                View view = new View();
                view.setEmpno(rs.getInt(1));
                view.setEname(rs.getString(2));
                view.setJob(rs.getString(3));
                view.setMgr(rs.getString(4));
                view.setHiredate(rs.getString(5));
                view.setSal(rs.getInt(6));
                view.setComm(rs.getString(7));
                view.setDeptno(rs.getInt(8));
                setList.add(view);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            try {
                if(stmt!=null)stmt.close();
                if(conn!=null)conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return setList;
    }
}
