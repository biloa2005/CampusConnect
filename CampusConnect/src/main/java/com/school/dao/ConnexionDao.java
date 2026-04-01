package com.school.dao;
import java.sql.*;
public class ConnexionDao {
private static final String URL="jdbc:mysql://localhost:3306/campus";
private static final String USER="root";
private static final String PASSWORD="biloa";

public static Connection getConnection() throws SQLException{
	try {
        Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
        e.printStackTrace();
    }
	return
			DriverManager.getConnection(URL,USER,PASSWORD);
}

}
