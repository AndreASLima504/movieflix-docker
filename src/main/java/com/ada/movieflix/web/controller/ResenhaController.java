package com.ada.movieflix.web.controller;

import com.ada.movieflix.entity.Filme;
import com.ada.movieflix.entity.Resenha;
import com.ada.movieflix.repository.jpa.FilmeRepository;
import com.ada.movieflix.repository.jpa.ResenhaRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/resenhas")
public class ResenhaController {

    private final ResenhaRepository repo;

    public ResenhaController(ResenhaRepository repo) {
        this.repo = repo;
    }

    @GetMapping("/{filmeId}")
    public List<Resenha> listarPorFilme(Long filmeId) {
        return repo.findByFilmeId(filmeId);
    }

    @PostMapping
    public Resenha criar(@RequestBody Resenha resenha) {
        return repo.save(resenha);
    }
}
