@HU-02
Feature: HU-02 · Medir variables del volante
  # Especificación de pruebas; no implica ejecución.

  @AT-02-1
  Scenario: AT-02-1 Esc. 1 (CF)
    Given DDR está activo
    And los sensores del volante funcionan correctamente
    When el conductor conduce el camión
    Then el sistema registra el ángulo de giro y la fuerza de agarre con su marca de tiempo
    And el sistema envía los valores al módulo de fusión

  @AT-02-2
  Scenario: AT-02-2 Esc. 2 (CF)
    Given el sistema cuenta con una línea base de fuerza de agarre del conductor
    When el agarre disminuye más de un 20 % respecto a su línea base
    And la disminución se mantiene durante 10 segundos
    Then el sistema genera un indicador de posible fatiga del canal del volante
    And el sistema envía el indicador al módulo de fusión
    
  @AT-02-3
  Scenario: AT-02-3 Esc. 3 (EX)
    Given DDR está activo
    When uno de los sensores del volante deja de entregar datos durante más de 5 segundos
      | sensor | tiempo_sin_lectura |
      | ángulo de giro | 6 s |
      | fuerza de agarre | 8 s |
    Then el sistema registra la falla del sensor
    And el sistema notifica la falla al técnico de mantenimiento IoT
    And el sistema continúa el monitoreo con el canal visual
