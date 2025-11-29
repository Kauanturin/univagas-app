// src/main/java/com/vagasuni/repository/UsuarioRepository.java
package main.java.com.univagas.repository;
import com.vagasuni.model.Usuario;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UsuarioRepository extends JpaRepository<Usuario, Long> {
    Usuario findByEmail(String email);
}