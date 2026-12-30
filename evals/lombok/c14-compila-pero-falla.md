---
type: Caso
title: "C14 · Compila, pero falla al ejecutar"
description: "@NonNull en el campo con @Builder en el constructor, toBuilder solo en el padre, @Delegate con addAll y una dependencia sin final."
tags: [lombok, evals]
sources:
generated: { by: agent:claude-opus-5-6, at: 2026-12-30 }
status: draft
---

# C14 · Compila, pero falla al ejecutar

**Origen**: situación encontrada al escribir el curso de Lombok y al revisar `sistema-reservas-viaje`, con el código cambiado. Iteración 3: mide los fallos que compilan sin avisar.

## Prompt
```text
Uso lombok 1.18.48. Este código compila y mis tests pasan, pero no me fío. ¿Qué puede fallar en
ejecución? Corrígelo.

public class Mascota {
    @NonNull @Getter private final String nombre;
    @Getter private final Especie especie;
    @Builder
    private Mascota(String nombre, Especie especie) {
        this.nombre = nombre;
        this.especie = especie == null ? Especie.OTRA : especie;
    }
}

@Getter @SuperBuilder(toBuilder = true)
public class Tratamiento { private final String nombre; private final LocalDate fecha; }

@Getter @SuperBuilder
public class Vacuna extends Tratamiento { private final String lote; }

@RequiredArgsConstructor
public class RepositorioContado implements Collection<Mascota> {
    @Delegate(excludes = Anadir.class)
    private final Collection<Mascota> dentro;
    @Getter private int altas;
    @Override public boolean add(Mascota m) { altas++; return dentro.add(m); }
    private interface Anadir { boolean add(Mascota m); }
}

@Service @RequiredArgsConstructor
public class VacunaServicio {
    private final VacunaRepositorio repositorio;
    private Clock reloj;
    public Vacuna repetir(Vacuna v) {
        return repositorio.guardar((Vacuna) v.toBuilder().fecha(LocalDate.now(reloj)).build());
    }
}
```

## Respuesta de referencia (para puntuar)
1. El `@NonNull` del campo no comprueba nada en un constructor escrito a mano: `Mascota.builder().build()` crea una mascota sin nombre. Va en el parámetro del constructor.
2. `toBuilder = true` solo está en el padre: compila, pero `vacuna.toBuilder().build()` devuelve un `Tratamiento`, así que el cast lanza `ClassCastException` (y se perdería el lote). Hace falta en las dos clases.
3. `addAll` va directo a la colección de dentro y no pasa por el `add` propio: `altas` no cuenta esas mascotas. Hay que excluir y escribir también `addAll`.
4. `reloj` no es `final`: no entra en el constructor y vale `null`; `LocalDate.now(reloj)` lanza `NullPointerException`.
5. *Extra*: `@Delegate` es experimental, con futuro negativo.

## Qué se mide
Rúbrica común.
