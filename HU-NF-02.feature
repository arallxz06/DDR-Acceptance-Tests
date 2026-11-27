@HU-NF-02
Feature: HU-NF-02 · Detectar fatiga con alta tasa de acierto y pocas falsas alertas
  # Especificación de pruebas; no implica ejecución.

  @AT-NF02-1
  Scenario: AT-NF02-1 Esc. 1 (CF)
    Given el equipo de pruebas dispone de un mismo conjunto de casos de conducción
    And el equipo evalúa cada caso con solo señales visuales, solo señales del volante y ambas señales
      | configuración |
      | solo señales visuales |
      | solo señales del volante |
      | ambas señales |
    When el equipo ejecuta la evaluación de las tres configuraciones
    Then la configuración con ambas señales alcanza al menos un 85 % de detección
    And la configuración con ambas señales supera en al menos 10 puntos porcentuales a cada señal por separado

  @AT-NF02-2
  Scenario: AT-NF02-2 Esc. 2 (CF)
    Given el equipo ejecutó la evaluación de las tres configuraciones
    When el equipo registra los resultados de cada configuración
    Then el equipo documenta los falsos negativos y los falsos positivos de cada configuración
    And el equipo compara los resultados entre configuraciones

  @AT-NF02-3
  Scenario: AT-NF02-3 Esc. 3 (EX)
    Given la configuración con ambas señales no cumple las metas de detección
    When el equipo analiza los resultados
    Then el equipo documenta el hallazgo
    And el equipo decide mantener, modificar o descartar la hipótesis en la siguiente iteración

