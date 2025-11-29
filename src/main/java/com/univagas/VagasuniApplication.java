// src/main/java/com/univagas/VagasuniApplication.java

package main.java.com.univagas; // O pacote principal do seu projeto

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class VagasuniApplication {

    public static void main(String[] args) {
        // Este método estático inicia a aplicação Spring Boot
        SpringApplication.run(VagasuniApplication.class, args);
    }
}