package com.ada.movieflix.repository.jpa;

import com.ada.movieflix.entity.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
    public Usuario findByEmailAndSenha(String email, String senha);
}
