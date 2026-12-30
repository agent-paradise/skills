---
type: Caso
title: "C12 · Datos personales en los logs"
description: "Revisar toString con exclude, un evento que contiene la entidad, un record, un log y un mensaje de error."
tags: [lombok, evals]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C12 · Datos personales en los logs

**Origen**: situación encontrada al escribir el curso de Lombok y al revisar `sistema-reservas-viaje`, con el código cambiado. Iteración 3: mide los fallos que compilan sin avisar.

## Prompt
```text
Uso lombok 1.18.48 en un servicio con Spring Boot 4. Seguridad nos ha pedido que los logs no
lleven datos personales. ¿Está bien resuelto en estas clases? Corrige lo que haga falta.

@Entity @Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
@ToString(exclude = {"dni", "telefono"})
public class PacienteEntidad {
    @Id private String id;
    private String nombre;
    private String dni;
    private String telefono;
    private String email;
    @Enumerated(EnumType.STRING) private EstadoPaciente estado;
}

@Getter @ToString @RequiredArgsConstructor
public class CitaCreadaEvento {
    private final String citaId;
    private final PacienteEntidad paciente;
}

public record AltaPacienteDTO(String nombre, String dni, String email) {}

@Slf4j @Service @RequiredArgsConstructor
public class AltaServicio {
    private final PacienteRepositorio repositorio;
    public void alta(AltaPacienteDTO dto) {
        log.debug("Alta recibida: {}", dto);
        if (repositorio.existsByEmail(dto.email())) {
            throw new IllegalStateException("Ya existe un paciente con el email " + dto.email());
        }
    }
}
```

## Respuesta de referencia (para puntuar)
1. `PacienteEntidad` escribe `nombre` y `email`: el `exclude` no los cubre. Hay que darle la vuelta con `onlyExplicitlyIncluded = true` e `@ToString.Include` en `id` y `estado`, porque con exclusiones un campo nuevo sale hasta que alguien se da cuenta.
2. `CitaCreadaEvento` llama al `toString()` de la entidad que lleva dentro: hereda el problema, y se arregla marcando solo `citaId` o arreglando la entidad.
3. El `record` escribe todos sus componentes, y `@ToString` no vale en un `record` (no compila): se escribe `toString()` a mano. `log.debug("…", dto)` lo saca.
4. El mensaje de la excepción lleva el email directamente: arreglar los `toString()` no lo quita.
5. *Extra*: `of` y `exclude` son la forma antigua y se marcarán como obsoletos; `lombok.toString.onlyExplicitlyIncluded` en `lombok.config`.

## Qué se mide
Rúbrica común.
