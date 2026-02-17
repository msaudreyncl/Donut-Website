package ph.pup.itech.donut.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import ph.pup.itech.donut.dao.UserDao;
import ph.pup.itech.donut.model.UserModel;

public class User_Data extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        switch (action) {
            case "/User_Data/create/form":
                showUserCreateForm(request, response);
                break;
            case "/User_Data/create":
                createUser(request, response);
                break;
            case "/User_Data/update/form":
                showUserUpdateForm(request, response);
                break;
            case "/User_Data/update":
                updateUser(request, response);
                break;
            case "/User_Data/delete":
                deleteUser(request, response);
                break;
            default:
                viewUser(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void viewUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        UserDao user = new UserDao();
        ArrayList<UserModel> userList = user.getUserList();
        request.setAttribute("userList", userList);
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/User_Data.jsp");
        rd.forward(request, response);
    }

    private void showUserCreateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/usercreate.jsp");
        rd.forward(request, response);
    }

    private void createUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        String password = request.getParameter("password");
        String firstName = request.getParameter("firstName");
        String middleName = request.getParameter("middleName");
        String lastName = request.getParameter("lastName");
        String accountStatus = request.getParameter("accountStatus");
        String loginStatus = request.getParameter("loginStatus");
        String userType = request.getParameter("userType");

        UserDao user = new UserDao();
        UserModel existingUser = user.getUserDetails(userId);

        if (existingUser != null) {
            request.setAttribute("errorMessage", "User ID already exists. User registration unsuccessful.");
            showUserCreateForm(request, response);
        } else {
            // Create new user
            UserModel createUser = new UserModel(
                    userId, password, firstName, middleName, lastName, accountStatus, loginStatus, userType);
            user.createUser(createUser);

            // Set success message and forward to the form again
            request.setAttribute("successMessage", "User has been successfully added.");
            showUserCreateForm(request, response);
        }
    }

    private void showUserUpdateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        UserDao user = new UserDao();
        UserModel userDetails = user.getUserDetails(userId);
        request.setAttribute("userDetails", userDetails);
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/userupdate.jsp");
        rd.forward(request, response);
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        String password = request.getParameter("password");
        String firstName = request.getParameter("firstName");
        String middleName = request.getParameter("middleName");
        String lastName = request.getParameter("lastName");
        String accountStatus = request.getParameter("accountStatus");
        String loginStatus = request.getParameter("loginStatus");
        String userType = request.getParameter("userType");

        UserDao user = new UserDao();
        UserModel updateUser = new UserModel(
                userId, password, firstName, middleName, lastName, accountStatus, loginStatus, userType);
        user.updateUser(updateUser);

        request.setAttribute("successMessage", "User has been successfully updated.");

        showUserUpdateForm(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId"));
        UserDao user = new UserDao();
        user.deleteUser(userId);
        response.sendRedirect(request.getContextPath() + "/User_Data_ADMIN_ONLY");
    }
}
