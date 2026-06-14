package test;

import dao.BusDAO;

public class TestDAO {

    public static void main(String[] args) {

        BusDAO dao = new BusDAO();

        System.out.println(
                dao.getAllBuses().size()
        );
    }
}