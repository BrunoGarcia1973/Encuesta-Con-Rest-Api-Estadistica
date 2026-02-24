package back;

import javax.persistence.*;

@Entity
public class Respuesta {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE)
    private int idRespuesta;

    private String pregunta;
    private String respuesta;

    @ManyToOne
    private Encuesta encuesta;

    // Constructores
    public Respuesta() {
    }

    public Respuesta(Encuesta encuesta, int idRespuesta, String pregunta, String respuesta) {
        this.encuesta = encuesta;
        this.idRespuesta = idRespuesta;
        this.pregunta = pregunta;
        this.respuesta = respuesta;
    }

    // geter y seter

    public Encuesta getEncuesta() {
        return encuesta;
    }

    public void setEncuesta(Encuesta encuesta) {
        this.encuesta = encuesta;
    }

    public int getIdRespuesta() {
        return idRespuesta;
    }

    public void setIdRespuesta(int idRespuesta) {
        this.idRespuesta = idRespuesta;
    }

    public String getPregunta() {
        return pregunta;
    }

    public void setPregunta(String pregunta) {
        this.pregunta = pregunta;
    }

    public String getRespuesta() {
        return respuesta;
    }

    public void setRespuesta(String respuesta) {
        this.respuesta = respuesta;
    }
}
