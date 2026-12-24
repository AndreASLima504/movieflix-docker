package com.ada.movieflix.repository.jpa;

import com.ada.movieflix.entity.Filme;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FilmeRepository extends JpaRepository<Filme, Long> {
}
