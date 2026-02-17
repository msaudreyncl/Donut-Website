package ph.pup.itech.donut.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import ph.pup.itech.donut.model.UserModel;

public class UserDao {

    public ArrayList<UserModel> getUserList() {
        ArrayList<UserModel> userList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "select * from user";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                UserModel user = new UserModel();
                user.setUserId(rs.getInt("UserId"));
                user.setPassword(rs.getString("Password"));
                user.setFirstName(rs.getString("FirstName"));
                user.setMiddleName(rs.getString("MiddleName"));
                user.setLastName(rs.getString("LastName"));
                user.setAccountStatus(rs.getString("AccountStatus"));
                user.setLoginStatus(rs.getString("LoginStatus"));
                user.setUserType(rs.getString("UserType"));
                userList.add(user);
            }
            conn.close();
        } catch (SQLException e) {
            System.out.println("getUserList Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
        }
        return userList;
    }

    public UserModel getUserDetails(int userId) {
        UserModel userDetails = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = ""
                + "select UserId, "
                + "Password, "
                + "FirstName, "
                + "MiddleName, "
                + "LastName, "
                + "AccountStatus, "
                + "LoginStatus, "
                + "UserType "
                + "from user "
                + "where UserId = ? ";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, userId);
            rs = ps.executeQuery();
            if (rs.next()) {
                userId = rs.getInt("UserId");
                String password = rs.getString("Password");
                String firstName = rs.getString("FirstName");
                String middleName = rs.getString("MiddleName");
                String lastName = rs.getString("LastName");
                String accountStatus = rs.getString("AccountStatus");
                String loginStatus = rs.getString("LoginStatus");
                String userType = rs.getString("UserType");
                userDetails = new UserModel(userId, password, firstName, middleName, lastName, accountStatus, loginStatus, userType);
            }
        } catch (SQLException e) {
            System.out.println("getUserDetails Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
        }
        return userDetails;
    }

    public boolean createUser(UserModel user) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "insert into user ("
                + "UserId, "
                + "Password, "
                + "FirstName, "
                + "MiddleName, "
                + "LastName, "
                + "AccountStatus, "
                + "LoginStatus, "
                + "UserType) "
                + "values (?,?,?,?,?,?,?,?)";

        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, user.getUserId());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getFirstName());
            ps.setString(4, user.getMiddleName());
            ps.setString(5, user.getLastName());
            ps.setString(6, user.getAccountStatus());
            ps.setString(7, user.getLoginStatus());
            ps.setString(8, user.getUserType());
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("createUser Error: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
        }
        return success;
    }

    public boolean updateUser(UserModel user) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "update user set "
                + "Password = ?, "
                + "FirstName = ?, "
                + "MiddleName = ?, "
                + "LastName = ?, "
                + "AccountStatus = ?, "
                + "LoginStatus = ?, "
                + "UserType = ? "
                + "where UserId = ? ";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(8, user.getUserId());
            ps.setString(1, user.getPassword());
            ps.setString(2, user.getFirstName());
            ps.setString(3, user.getMiddleName());
            ps.setString(4, user.getLastName());
            ps.setString(5, user.getAccountStatus());
            ps.setString(6, user.getLoginStatus());
            ps.setString(7, user.getUserType());
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("updateUser Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
        }
        return success;
    }

    public boolean deleteUser(int userId) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "DELETE FROM user "
                + "WHERE UserId = ?";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, userId);
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("deleteUser Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    // ignore
                }
            }
        }
        return success;
    }
}
