// src/main/java/com/vagasuni/controller/VagaController.java
package main.java.com.univagas.controller;

import com.vagasuni.model.Vaga;
import com.vagasuni.repository.VagaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/vagas")
public class VagaController {

    @Autowired
    private VagaRepository vagaRepository;

    // Endpoint: GET /api/vagas
    @GetMapping
    public List<Vaga> listarTodas() {
        return vagaRepository.findAll();
    }

    // Endpoint: POST /api/vagas
    @PostMapping
    public Vaga criarVaga(@RequestBody Vaga vaga) {
        return vagaRepository.save(vaga);
    }
    
    // Endpoint: GET /api/vagas/{id}
    @GetMapping("/{id}")
    public Vaga buscarPorId(@PathVariable Long id) {
        return vagaRepository.findById(id).orElse(null);
    }
}