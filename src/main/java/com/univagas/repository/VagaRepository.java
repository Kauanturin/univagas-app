// src/main/java/com/vagasuni/repository/VagaRepository.java
package main.java.com.univagas.repository;

import com.vagasuni.model.Vaga;
import org.springframework.data.jpa.repository.JpaRepository;

public interface VagaRepository extends JpaRepository<Vaga, Long> {
    // Métodos de filtro virão aqui (ex: List<Vaga> findByModalidade(String modalidade);)
}