/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.curso.model;

/**
 *
 * @author henri
 */
public class Cidade {
    private int id;
    private String nome;
    private Estado estado;
    private String situacao;

    public Cidade(int id, String nome, Estado estado, String situacao) {
        this.id = id;
        this.nome = nome;
        this.estado = estado;
        this.situacao = situacao;
    }

    public Cidade() {
        this.id = 0;
        this.nome = "";
        this.situacao = "";
        this.estado = new Estado();
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public Estado getEstado() {
        return estado;
    }

    public void setEstado(Estado estado) {
        this.estado = estado;
    }

    public String getSituacao() {
        return situacao;
    }

    public void setSituacao(String situacao) {
        this.situacao = situacao;
    }
    
    
}
