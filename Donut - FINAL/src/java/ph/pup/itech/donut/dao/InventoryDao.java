/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ph.pup.itech.donut.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import ph.pup.itech.donut.model.InventoryModel;

/**
 *
 * @author nicole
 */
public class InventoryDao {

    public ArrayList<InventoryModel> getInventoryList() {
        ArrayList<InventoryModel> inventoryList = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = "select * from inventory";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while (rs.next()) {
                InventoryModel inventory = new InventoryModel();
                inventory.setProductId(rs.getInt("ProductId"));
                inventory.setProductName(rs.getString("ProductName"));
                inventory.setProductVariation(rs.getString("ProductVariation"));
                inventory.setPrice(rs.getInt("Price"));
                inventory.setStocks(rs.getInt("Stocks"));
                inventoryList.add(inventory);
            }
            conn.close();
        } catch (SQLException e) {
            System.out.println("getInventoryList Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    //ignore
                }
            }

        }
        return inventoryList;
    }

    public InventoryModel getInventoryDetails(int productId) {
        InventoryModel inventoryDetails = null;
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        String query = ""
                + "select ProductId, "
                + "ProductName, "
                + "ProductVariation, "
                + "Price, "
                + "Stocks "
                + "from inventory "
                + "where ProductId = ? ";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, productId);
            rs = ps.executeQuery();
            if (rs.next()) {
                productId = rs.getInt("ProductId");
                String productName = rs.getString("ProductName");
                String productVariation = rs.getString("ProductVariation");
                int price = rs.getInt("Price");
                int stocks = rs.getInt("Stocks");
                inventoryDetails = new InventoryModel(productId, productName, productVariation, price, stocks);
            }
        } catch (SQLException e) {
            System.out.println("getInventoryDetails Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    //ignore
                }
            }

        }
        return inventoryDetails;
    }

    public boolean createInventory(InventoryModel inventory) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "insert into inventory ("
                + "ProductId, "
                + "ProductName, "
                + "ProductVariation, "
                + "Price, "
                + "Stocks) "
                + "values (?,?,?,?,?)";

        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, inventory.getProductId());
            ps.setString(2, inventory.getProductName());
            ps.setString(3, inventory.getProductVariation());
            ps.setInt(4, inventory.getPrice());
            ps.setInt(5, inventory.getStocks());
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("createInventory Error: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            
        }
        return success;
    }

    public boolean updateInventory(InventoryModel inventory) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "update inventory set "
                + "ProductName = ?, "
                + "ProductVariation = ?, "
                + "Price = ?, "
                + "Stocks = ? "
                + "where ProductId = ? ";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(5, inventory.getProductId());
            ps.setString(1, inventory.getProductName());
            ps.setString(2, inventory.getProductVariation());
            ps.setInt(3, inventory.getPrice());
            ps.setInt(4, inventory.getStocks());
            int rowAffected = ps.executeUpdate();
            if (rowAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("updateInventory Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            
        }
        return success;
    }

    public boolean deleteInventory(int productId) {
        boolean success = false;
        Connection conn = null;
        PreparedStatement ps = null;
        String query = "DELETE FROM inventory "
                + "WHERE ProductId = ?";
        try {
            conn = ConnectionPool.getConnection();
            ps = conn.prepareStatement(query);
            ps.setInt(1, productId);
            int rowAffected = ps.executeUpdate();
            if (rowAffected != 0) {
                success = true;
            }
        } catch (SQLException e) {
            System.out.println("deleteInventory Error: " + e);
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    //ignore
                }
            }
            
        }
        return success;
    }
}
