package back;

import javax.persistence.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Entity
public class Encuesta {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE)
    private int idEncuesta;

    private LocalDate fechaEncuesta;
    private String nombreEncuesta;

    @OneToMany(mappedBy = "encuesta", cascade = CascadeType.ALL)
    private List<Respuesta> listaRespuesta = new ArrayList<>();

    // Constructores
    public Encuesta() {
    }

    public Encuesta(LocalDate fechaEncuesta, int idEncuesta, List<Respuesta> listaRespuesta, String nombreEncuesta) {
        this.fechaEncuesta = fechaEncuesta;
        this.idEncuesta = idEncuesta;
        this.listaRespuesta = listaRespuesta;
        this.nombreEncuesta = nombreEncuesta;
    }

    // geter y seter
    public LocalDate getFechaEncuesta() {
        return fechaEncuesta;
    }

    public void setFechaEncuesta(LocalDate fechaEncuesta) {
        this.fechaEncuesta = fechaEncuesta;
    }

    public int getIdEncuesta() {
        return idEncuesta;
    }

    public void setIdEncuesta(int idEncuesta) {
        this.idEncuesta = idEncuesta;
    }

    public List<Respuesta> getListaRespuesta() {
        return listaRespuesta;
    }

    public void setListaRespuesta(List<Respuesta> listaRespuesta) {
        this.listaRespuesta = listaRespuesta;
    }

    public String getNombreEncuesta() {
        return nombreEncuesta;
    }

    public void setNombreEncuesta(String nombreEncuesta) {
        this.nombreEncuesta = nombreEncuesta;
    }
}
