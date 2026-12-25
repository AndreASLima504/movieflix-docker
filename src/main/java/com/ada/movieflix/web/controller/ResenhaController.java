package com.ada.movieflix.web.controller;

import com.ada.movieflix.entity.Filme;
import com.ada.movieflix.entity.Resenha;
import com.ada.movieflix.entity.Usuario;
import com.ada.movieflix.repository.jpa.FilmeRepository;
import com.ada.movieflix.repository.jpa.ResenhaRepository;
import com.ada.movieflix.repository.jpa.UsuarioRepository;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/resenhas")
public class ResenhaController {

    private final ResenhaRepository repo;
    private final FilmeRepository filmeRepo;
    private final UsuarioRepository usuarioRepo;

    public ResenhaController(ResenhaRepository repo, FilmeRepository filmeRepo, UsuarioRepository usuarioRepo) {
        this.repo = repo;
        this.filmeRepo = filmeRepo;
        this.usuarioRepo = usuarioRepo;
    }

    @GetMapping("/{filmeId}")
    public List<Resenha> listarPorFilme(@PathVariable Long filmeId) {
        return repo.findByFilme_Id(filmeId);
    }

    @PostMapping
    public Resenha criar(@RequestBody Resenha resenha) {
        Filme filme = filmeRepo.findById(resenha.getFilme().getId())
                .orElseThrow(() -> new RuntimeException("Filme não encontrado"));

        Usuario usuario = usuarioRepo.findById(resenha.getUsuario().getId())
                .orElseThrow(() -> new RuntimeException("Usuário não encontrado"));

        resenha.setFilme(filme);
        resenha.setUsuario(usuario);

        return repo.save(resenha);
    }
}
