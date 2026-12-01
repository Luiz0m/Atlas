package am.atlas;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class ConnectionDB {
    private ConnectionDB() {

    }

    public static Connection getConnection() throws SQLException {
        String url = System.getenv().getOrDefault("ATLAS_DB_URL",
                "jdbc:mysql://localhost:3306/world_atlas");
        String user = System.getenv().getOrDefault("ATLAS_DB_USER", "root");
        String password = System.getenv().getOrDefault("ATLAS_DB_PASSWORD", "");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Connector/J is missing", e);
        }
        return DriverManager.getConnection(url, user, password);
    }
}
