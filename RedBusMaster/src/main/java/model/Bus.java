package model;

public class Bus {

    private int id;
    private String busName;
    private String busNumber;
    private String source;
    private String destination;
    private String departureTime;
    private String arrivalTime;
    private double price;

    public Bus() {}

    public Bus(int id, String busName, String busNumber, String source,
               String destination, String departureTime, String arrivalTime, double price) {
        this.id = id;
        this.busName = busName;
        this.busNumber = busNumber;
        this.source = source;
        this.destination = destination;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.price = price;
    }

    // Getters
    public int getId() { return id; }
    public String getBusName() { return busName; }
    public String getBusNumber() { return busNumber; }
    public String getSource() { return source; }
    public String getDestination() { return destination; }
    public String getDepartureTime() { return departureTime; }
    public String getArrivalTime() { return arrivalTime; }
    public double getPrice() { return price; }
}