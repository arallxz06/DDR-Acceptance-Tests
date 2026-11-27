@HU-05
Feature: HU-05 · Confirmar la alerta con una sola acción
  # Especificación de pruebas; no implica ejecución.

  @AT-05-1
  Scenario: AT-05-1 Esc. 1 (CF)
    Given existe una alerta activa en cabina
    When el conductor presiona el botón de confirmación o emite el comando de confirmación
    Then el sistema silencia la alerta
    And el sistema registra la hora de respuesta del conductor
    And el sistema notifica la confirmación al panel SSOMA

  @AT-05-2
  Scenario: AT-05-2 Esc. 2 (EX)
    Given existe una alerta activa en cabina
    And el conductor no confirma la alerta
    When transcurren 15 segundos desde la emisión de la alerta
    Then el sistema escala el aviso al supervisor SSOMA
    And el sistema mantiene la alerta activa en cabina

  @AT-05-3
  Scenario: AT-05-3 Esc. 3 (EX)
    Given no existe una alerta activa en cabina
    When el conductor presiona el botón de confirmación
    Then el sistema ignora la acción
    And el sistema no genera ningún registro de respuesta

