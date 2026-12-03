# StudyFlow | Acceptance Tests

**Nexora Solutions — IHC y Tecnologías Móviles | UPC**

## Descripción

StudyFlow es una plataforma digital orientada a facilitar la organización académica, la gestión del tiempo y el seguimiento del rendimiento de estudiantes universitarios. Asimismo, brinda a los tutores herramientas para acompañar el progreso académico de sus estudiantes.

Este repositorio contiene las especificaciones de las pruebas de aceptación del proyecto, elaboradas mediante **Behavior-Driven Development (BDD)** y el lenguaje **Gherkin**, a partir de las historias de usuario y sus criterios de aceptación establecidos en el informe de StudyFlow.

## Objetivo

Definir el comportamiento esperado de las funcionalidades de StudyFlow mediante escenarios claros, verificables y trazables a los requerimientos del proyecto, facilitando la comunicación entre el equipo de desarrollo y los usuarios.

## Cobertura de pruebas

| Indicador | Total |
| --- | ---: |
| Historias de usuario especificadas (HU01–HU53) | 53 |
| Archivos `.feature` | 53 |
| Escenarios y Scenario Outlines | 170 |
| Casos de prueba al expandir los Examples | 224 |
| Cobertura documental de historias de usuario | 100 % |

Las especificaciones abarcan el registro y la autenticación, la gestión de cursos y actividades académicas, la planificación, el seguimiento del progreso, la vinculación con tutores, las alertas, las preferencias y las herramientas de concentración.

## Estructura del repositorio

```text
GherkinSTUDYFLOW.features/
├── features/
│   ├── hu01-studyflow-benefits-for-visitors.feature
│   ├── hu02-access-registration-from-the-landing-page.feature
│   ├── hu03-university-student-registration.feature
│   ├── ...
│   └── hu53-simulate-academic-planning-scenarios.feature
└── README.md
```

Cada archivo corresponde a una historia de usuario y se identifica mediante una etiqueta `@HUXX`, lo que permite relacionar los escenarios con los requerimientos del informe.

## Ejemplo de prueba de aceptación

```gherkin
@HU01
Feature: StudyFlow benefits for visitors

  Scenario: View benefits by profile
    Given a visitor is on the public landing page without signing in
    When the visitor opens the benefits section
    Then StudyFlow describes academic organization benefits for students
    And describes academic monitoring benefits for tutors
    And makes both descriptions available without authentication
```

## Metodología y convenciones

- **Feature:** funcionalidad que se desea validar.
- **Scenario:** situación específica de prueba.
- **Given:** contexto o condiciones iniciales.
- **When:** acción realizada por el usuario.
- **Then:** resultado esperado del sistema.
- **And:** condiciones, acciones o resultados complementarios.
- **Scenario Outline / Examples:** ejecución conceptual de un mismo escenario con diferentes datos de prueba.

Los escenarios están redactados en inglés e incluyen, cuando corresponde, flujos exitosos, validaciones, excepciones y casos alternativos.

## Estado y uso

Las especificaciones pueden revisarse directamente desde GitHub o mediante un editor compatible con Gherkin, como Visual Studio Code. Para automatizar su ejecución con herramientas como Cucumber o Behave, se requiere implementar las definiciones de los pasos y conectarlas con la aplicación.

La cobertura indicada corresponde a las historias documentadas; no representa resultados de ejecución ni certifica que las funcionalidades hayan superado las pruebas.

## Información académica

- **Proyecto:** StudyFlow
- **Equipo:** Nexora Solutions
- **Universidad:** Universidad Peruana de Ciencias Aplicadas (UPC)
- **Curso:** IHC y Tecnologías Móviles
- **Sección:** 6338
- **Año:** 2026

---

Desarrollado por Nexora Solutions como parte del proyecto académico StudyFlow.
