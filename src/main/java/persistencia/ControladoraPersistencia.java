package persistencia;

import back.Encuesta;
import back.Respuesta;

import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import java.util.ArrayList;
import java.util.List;

public class ControladoraPersistencia {

    private static final EntityManagerFactory emf = Persistence.createEntityManagerFactory("encuesta");

    EncuestaJpaController encuestaJpaController = new EncuestaJpaController(emf);
    RespuestaJpaController respuestaJpaController = new RespuestaJpaController(emf);

    //-----------------------------ENCUESTAS-----------------------------
    public void crearEncuesta(Encuesta encuesta) {
        encuestaJpaController.create(encuesta);
    }

    public void modificarEncuesta(Encuesta encuesta) {
        try {
            encuestaJpaController.edit(encuesta);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void eliminarEncuesta(int id) {
        encuestaJpaController.destroy(id);
    }

    public Encuesta traerEncuesta(int id) {
        return encuestaJpaController.findEncuesta(id);
    }

    public ArrayList<Encuesta> traerTodasEncuestas() {
        List<Encuesta> lista = encuestaJpaController.findEncuestaEntities();
        ArrayList<Encuesta> listaConver = new ArrayList<>(lista);
        return listaConver;
    }

    //-----------------------------RESPUESTAS-----------------------------
    public void crearRespuesta(Respuesta respuesta) {
        respuestaJpaController.create(respuesta);
    }

    public void modificarRespuesta(Respuesta respuesta) {
        try {
            respuestaJpaController.edit(respuesta);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void eliminarRespuesta(int id) {
        respuestaJpaController.destroy(id);
    }

    public Respuesta traerRespuesta(int id) {
        return respuestaJpaController.findRespuesta(id);
    }

    public ArrayList<Respuesta> traerTodasRespuesta() {
        List<Respuesta> lista = respuestaJpaController.findRespuestaEntities();
        ArrayList<Respuesta> listaConver = new ArrayList<>(lista);
        return listaConver;
    }
}
