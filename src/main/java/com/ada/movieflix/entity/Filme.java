package com.ada.movieflix.entity;

import jakarta.persistence.*;

import java.util.List;

@Table(name = "filme")
@Entity
public class Filme {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column
    private String titulo;

    @Column
    private String genero;

    @Column
    private Integer ano;

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "filme")
    private List<Resenha> resenhas;

    public Filme() {
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getGenero() { return genero; }
    public void setGenero(String genero) { this.genero = genero; }
    public Integer getAno() { return ano; }
    public void setAno(Integer ano) { this.ano = ano; }
}
