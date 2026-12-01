package am.atlas;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Objects;

@WebServlet("/countries")
public class AtlasServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final List<String> CONTINENTS = List.of("Ասիա", "Եվրոպա", "Աֆրիկա",
            "Հյուսիսային Ամերիկա", "Հարավային Ամերիկա", "Օվկիանիա");
    private final CountryDAO dao = new CountryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        String code = parameter(request, "code");
        String continent = parameter(request, "continent");
        String sort = parameter(request, "sort");
        String view = "catalog";
        try {
            if (!code.isEmpty()) {
                var country = dao.country(code);
                if (country.isEmpty()) {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    request.setAttribute("error", "Երկիրը չի գտնվել։");
                } else {
                    request.setAttribute("country", country.get(0));
                    request.setAttribute("photos", dao.photos(code));
                }
                view = "country";
            } else if ("stats".equals(parameter(request, "view"))) {
                request.setAttribute("counts", dao.counts());
                view = "stats";
            } else {
                request.setAttribute("countries", dao.countries(continent, sort));
            }
        } catch (SQLException e) {
            log("Unable to query atlas database", e);
            response.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            request.setAttribute("error", "Չհաջողվեց բեռնել տվյալները։ Ստուգիր MySQL-ի միացումը։");
        }
        request.setAttribute("continents", CONTINENTS);
        request.setAttribute("continent", continent);
        request.setAttribute("sort", sort);
        request.setAttribute("view", view);
        request.getRequestDispatcher("/WEB-INF/atlas.jsp").forward(request, response);
    }

    private String parameter(HttpServletRequest request, String key) {
        return Objects.toString(request.getParameter(key), "").strip();
    }
}
