package com.ada.movieflix.repository.jpa;

import com.ada.movieflix.entity.Resenha;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ResenhaRepository extends JpaRepository<Resenha, Long> {
    public List<Resenha> findByFilme_Id(Long id);
    public List<Resenha> findByUsuario_Id(Long id);
}
