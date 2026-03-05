package Model;

public class Order {

    private int id;
    private String name;
    private String phone;
    private String address;
    private String foodItem;
    private String status;

    // Default Constructor
    public Order() {
    }

    // Parameterized Constructor
    public Order(int id, String name, String phone, String address, String foodItem, String status) {
        this.id = id;
        this.name = name;
        this.phone = phone;
        this.address = address;
        this.foodItem = foodItem;
        this.status = status;
    }

    // Getter Methods
    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getPhone() {
        return phone;
    }

    public String getAddress() {
        return address;
    }

    public String getFoodItem() {
        return foodItem;
    }

    public String getStatus() {
        return status;
    }

    // Setter Methods
    public void setId(int id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public void setFoodItem(String foodItem) {
        this.foodItem = foodItem;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}