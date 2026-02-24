package back;

import persistencia.ControladoraPersistencia;

import java.util.ArrayList;

public class ControladoraLogica {

    ControladoraPersistencia controladoraPersistencia = new ControladoraPersistencia();


    //-----------------------------ENCUESTAS-----------------------------
    public void crearEncuesta(Encuesta encuesta) {
        controladoraPersistencia.crearEncuesta(encuesta);
    }

    public void modificarEncuesta(Encuesta encuesta) {
        controladoraPersistencia.modificarEncuesta(encuesta);
    }

    public void eliminarEncuesta(int id) {
        controladoraPersistencia.eliminarEncuesta(id);
    }

    public Encuesta traerEncuesta(int id) {
        return controladoraPersistencia.traerEncuesta(id);
    }

    public ArrayList<Encuesta> traerTodasEncuestas() {
        return controladoraPersistencia.traerTodasEncuestas();
    }

    //-----------------------------RESPUESTAS-----------------------------
    public void crearRespuesta(Respuesta respuesta) {
        controladoraPersistencia.crearRespuesta(respuesta);
    }

    public void modificarRespuesta(Respuesta respuesta) {
        controladoraPersistencia.modificarRespuesta(respuesta);
    }

    public void eliminarRespuesta(int id) {
        controladoraPersistencia.eliminarRespuesta(id);
    }

    public Respuesta traerRespuesta(int id) {
        return controladoraPersistencia.traerRespuesta(id);
    }

    public ArrayList<Respuesta> traerTodasRespuesta() {
        return controladoraPersistencia.traerTodasRespuesta();
    }
}
