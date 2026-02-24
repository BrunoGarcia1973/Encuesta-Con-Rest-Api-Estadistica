package Servlets;

import back.ControladoraLogica;
import back.Respuesta;
import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "SvAPIRespuestas", urlPatterns = {"/api/respuestas"})
public class SvAPIRespuestas extends HttpServlet {

    ControladoraLogica controladoraLogica = new ControladoraLogica();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Respuesta> listaRespuestas = controladoraLogica.traerTodasRespuesta();

        // 🚨 TRAMPA DE SENIOR (Evitando el bucle infinito) 🚨
        // Como Respuesta tiene adentro a Encuesta, y Encuesta tiene Respuestas,
        // si intentamos pasar el objeto puro, el programa entra en un bucle infinito y explota.
        // SOLUCIÓN: Armamos una lista limpia solo con los datos que le importan a los gráficos.

        List<Map<String, String>> datosLimpios = new ArrayList<>();

        for (Respuesta rta : listaRespuestas) {
            Map<String, String> item = new HashMap<>();
            item.put("pregunta", rta.getPregunta());
            item.put("valor", rta.getRespuesta());
            datosLimpios.add(item);
        }

        // 2. Usamos GSON para transformar nuestra lista limpia en un texto JSON
        Gson gson = new Gson();
        String jsonDinamico = gson.toJson(datosLimpios);

        // 3. Configuramos el Servlet para que avise que está enviando JSON y no HTML
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        // 4. Se lo escupimos en la cara a quien nos haya llamado (El Proyecto B)
        PrintWriter out = resp.getWriter();
        out.print(jsonDinamico);
        out.flush();
    }
}



