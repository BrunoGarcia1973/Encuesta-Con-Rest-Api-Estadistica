package persistencia;

import back.Encuesta;

import javax.persistence.*;
import javax.persistence.criteria.CriteriaQuery;
import java.util.List;

public class EncuestaJpaController {

    private EntityManagerFactory emf = null;

    public EncuestaJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public EncuestaJpaController() {
        emf = Persistence.createEntityManagerFactory("encuesta");
    }

    public void create(Encuesta encuesta) {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(encuesta);
            em.getTransaction().commit();
        } finally {
            if (em != null) em.close();
        }
    }

    public void edit(Encuesta encuesta) throws Exception {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            encuesta = em.merge(encuesta);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (findEncuesta(encuesta.getIdEncuesta()) == null) {
                throw new Exception("El registro no existe.");
            }
            throw ex;
        } finally {
            if (em != null) em.close();
        }
    }

    public void destroy(int id) {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            Encuesta encuesta;
            try {
                encuesta = em.getReference(Encuesta.class, id);
                encuesta.getIdEncuesta();
            } catch (EntityNotFoundException enfe) {
                throw new EntityNotFoundException("El registro con id " + id + " ya no existe.");
            }
            em.remove(encuesta);
            em.getTransaction().commit();
        } finally {
            if (em != null) em.close();
        }
    }

    public List<Encuesta> findEncuestaEntities() {
        return findEncuestaEntities(true, -1, -1);
    }

    private List<Encuesta> findEncuestaEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Encuesta.class));
            Query q = em.createQuery(cq);
            if (!all) {
                q.setMaxResults(maxResults);
                q.setFirstResult(firstResult);
            }
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public Encuesta findEncuesta(int id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Encuesta.class, id);
        } finally {
            em.close();
        }
    }

}
