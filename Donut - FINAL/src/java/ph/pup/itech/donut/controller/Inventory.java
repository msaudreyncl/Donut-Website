/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ph.pup.itech.donut.controller;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import ph.pup.itech.donut.dao.InventoryDao;
import ph.pup.itech.donut.model.InventoryModel;

/**
 *
 * @author nicole
 */
public class Inventory extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        switch (action) {
            case "/inventory/create/form":
                showInventoryCreateForm(request, response);
                break;
            case "/inventory/create":
                createInventory(request, response);
                break;
            case "/inventory/update/form":
                showInventoryUpdateForm(request, response);
                break;
            case "/inventory/update":
                updateInventory(request, response);
                break;
            case "/inventory/delete":
                deleteInventory(request, response);
                break;
            default:
                viewInventory(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void viewInventory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        InventoryDao inventory = new InventoryDao();
        ArrayList<InventoryModel> inventoryList = inventory.getInventoryList();
        request.setAttribute("inventoryList", inventoryList);
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/inventory.jsp");
        rd.forward(request, response);
    }

    private void showInventoryCreateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/inventorycreate.jsp");
        rd.forward(request, response);
    }

    private void createInventory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        String productName = request.getParameter("productName");
        String productVariation = request.getParameter("productVariation");
        int price = Integer.parseInt(request.getParameter("price"));
        int stocks = Integer.parseInt(request.getParameter("stocks"));

        InventoryDao inventory = new InventoryDao();
        InventoryModel existingInventory = inventory.getInventoryDetails(productId);

        if (existingInventory != null) {
            request.setAttribute("errorMessage", "Product ID already exists. Product registration unsuccessful.");
            showInventoryCreateForm(request, response);
        } else {
            InventoryModel createInventory = new InventoryModel(
                    productId, productName, productVariation, price, stocks);
            inventory.createInventory(createInventory);

            request.setAttribute("successMessage", "Product has been successfully added to the inventory.");
            showInventoryCreateForm(request, response);
        }
    }

    private void showInventoryUpdateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        InventoryDao inventory = new InventoryDao();
        InventoryModel inventoryDetails = inventory.getInventoryDetails(productId);
        request.setAttribute("inventoryDetails", inventoryDetails);
        RequestDispatcher rd = getServletContext().getRequestDispatcher(
                "/WEB-INF/Inventory/inventoryupdate.jsp");
        rd.forward(request, response);
    }

    private void updateInventory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        String productName = request.getParameter("productName");
        String productVariation = request.getParameter("productVariation");
        int price = Integer.parseInt(request.getParameter("price"));
        int stocks = Integer.parseInt(request.getParameter("stocks"));
        
        InventoryDao inventory = new InventoryDao();
        InventoryModel updateInventory = new InventoryModel(
                productId, productName, productVariation, price, stocks);
        inventory.updateInventory(updateInventory);

        request.setAttribute("successMessage", "Product has been successfully updated.");

        showInventoryUpdateForm(request, response);
    }

    private void deleteInventory(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = Integer.parseInt(request.getParameter("productId"));
        InventoryDao inventory = new InventoryDao();
        inventory.deleteInventory(productId);
        response.sendRedirect(request.getContextPath() + "/inventory");
    }
}
