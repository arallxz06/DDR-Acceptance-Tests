@HU-NF-01
Feature: HU-NF-01 · Emitir la alerta con baja latencia
  # Especificación de pruebas; no implica ejecución.

  @AT-NF01-1
  Scenario: AT-NF01-1 Esc. 1 (CF)
    Given el sistema detecta un nivel de riesgo «medio» o «alto»
      | nivel de riesgo | latencia máxima (s) |
      | medio | 2 |
      | alto | 2 |
    When el sistema calcula el riesgo y emite la alerta
    Then la alerta se emite en cabina en un máximo de 2 segundos desde la detección

  @AT-NF01-2
  Scenario: AT-NF01-2 Esc. 3 (EX)
    Given la latencia de una alerta supera los 2 segundos
    When el sistema emite la alerta
    Then el sistema registra el evento de degradación para su análisis
    And el sistema emite la alerta de todas formas

