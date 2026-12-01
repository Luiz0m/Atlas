package am.atlas;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public final class CountryDAO {
    public List<Map<String, Object>> countries(String continent, String sort) throws SQLException {
        // Only these fixed SQL fragments may be used for sorting.
        String order = switch (sort) {
            case "population" -> "population DESC, name";
            case "area" -> "area DESC, name";
            default -> "name";
        };
        return query("SELECT * FROM countries WHERE (? = '' OR continent = ?) ORDER BY " + order,
                continent, continent);
    }

    public List<Map<String, Object>> counts() throws SQLException {
        return query("""
                SELECT continent, COUNT(*) AS total
                FROM countries GROUP BY continent ORDER BY total DESC, continent
                """);
    }

    public List<Map<String, Object>> country(String code) throws SQLException {
        return query("SELECT * FROM countries WHERE code = ?", code);
    }

    public List<Map<String, Object>> photos(String code) throws SQLException {
        return query("SELECT * FROM country_photos WHERE country_code = ? ORDER BY position", code);
    }

    private List<Map<String, Object>> query(String sql, String... parameters) throws SQLException {
        var result = new ArrayList<Map<String, Object>>();
        try (var connection = ConnectionDB.getConnection();
             var statement = connection.prepareStatement(sql)) {
            for (int i = 0; i < parameters.length; i++) {
                statement.setString(i + 1, parameters[i]);
            }
            try (var rows = statement.executeQuery()) {
                var columns = rows.getMetaData();
                while (rows.next()) {
                    var row = new LinkedHashMap<String, Object>();
                    for (int i = 1; i <= columns.getColumnCount(); i++) {
                        row.put(columns.getColumnLabel(i), rows.getObject(i));
                    }
                    result.add(row);
                }
            }
        }
        return result;
    }
}
