/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package ph.pup.itech.donut.model;

/**
 *
 * @author nicole
 */
public class InventoryModel {

    private int productId;
    private String productName;
    private String productVariation;
    private int price;
    private int stocks;

    public InventoryModel() {
        //Set as empty
    }

    public InventoryModel(
            int productId,
            String productName,
            String productVariation) {
        this.productId = productId;
        this.productName = productName;
        this.productVariation = productVariation;
    }

    public InventoryModel(
            int productId,
            String productName,
            String productVariation,
            int price,
            int stocks) {
        this.productId = productId;
        this.productName = productName;
        this.productVariation = productVariation;
        this.price = price;
        this.stocks = stocks;

    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
    }

    public String getProductVariation() {
        return productVariation;
    }

    public void setProductVariation(String productVariation) {
        this.productVariation = productVariation;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public int getStocks() {
        return stocks;
    }

    public void setStocks(int stocks) {
        this.stocks = stocks;
    }

}
