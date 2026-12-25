package com.ada.movieflix.web.controller;

import com.ada.movieflix.entity.Filme;
import com.ada.movieflix.entity.Usuario;
import com.ada.movieflix.repository.jpa.FilmeRepository;
import com.ada.movieflix.repository.jpa.UsuarioRepository;
import com.ada.movieflix.web.dto.LoginDTO;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/usuarios")
public class UsuarioController {

    private final UsuarioRepository repo;

    public UsuarioController(UsuarioRepository repo) {
        this.repo = repo;
    }

    @PostMapping("/login")
    public Usuario logar(@RequestBody LoginDTO dto) {
        return repo.findByEmailAndSenha(dto.email(), dto.senha());
    }

    @PostMapping
    public Usuario criar(@RequestBody Usuario usuario) {
        return repo.save(usuario);
    }
}
