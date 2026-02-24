package Servlets;

import back.ControladoraLogica;
import back.Encuesta;
import back.Respuesta;
import persistencia.ControladoraPersistencia;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "SvEncuesta", urlPatterns = {"/SvEncuesta"})
public class SvEncuesta extends HttpServlet {

    ControladoraLogica controladoraLogica = new ControladoraLogica();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            String accion = req.getParameter("accion");
            switch (accion) {
                case "enviarEncuesta":
                    String rta1 = req.getParameter("P1");
                    String rta2 = req.getParameter("P2");
                    String rta3 = req.getParameter("P3");
                    String rta4 = req.getParameter("P4");
                    String rta5 = req.getParameter("P5");

                    Encuesta encuesta = new Encuesta();
                    encuesta.setFechaEncuesta(LocalDate.now());
                    encuesta.setNombreEncuesta("Encuesta POST venta Inmobiliaria");
                    controladoraLogica.crearEncuesta(encuesta);

                    Respuesta respuesta = new Respuesta();
                    respuesta.setPregunta("P1");
                    respuesta.setRespuesta(rta1);
                    respuesta.setEncuesta(encuesta);

                    Respuesta respuesta1 = new Respuesta();
                    respuesta1.setPregunta("P2");
                    respuesta1.setRespuesta(rta2);
                    respuesta1.setEncuesta(encuesta);

                    Respuesta respuesta2 = new Respuesta();
                    respuesta2.setPregunta("P3");
                    respuesta2.setRespuesta(rta3);
                    respuesta2.setEncuesta(encuesta);

                    Respuesta respuesta3 = new Respuesta();
                    respuesta3.setPregunta("P4");
                    respuesta3.setRespuesta(rta4);
                    respuesta3.setEncuesta(encuesta);

                    Respuesta respuesta4 = new Respuesta();
                    respuesta4.setPregunta("P5");
                    respuesta4.setRespuesta(rta5);
                    respuesta4.setEncuesta(encuesta);

                    controladoraLogica.crearRespuesta(respuesta);
                    controladoraLogica.crearRespuesta(respuesta1);
                    controladoraLogica.crearRespuesta(respuesta2);
                    controladoraLogica.crearRespuesta(respuesta3);
                    controladoraLogica.crearRespuesta(respuesta4);
                    resp.sendRedirect("exitoEncuesta.jsp");
                    break;
            }
    }
}
