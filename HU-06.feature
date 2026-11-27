@HU-06
Feature: HU-06 · Recibir alertas de fatiga en el panel SSOMA
  @AT-06-1
  Scenario: AT-06-1 Esc. 1 (CF)
    Given el sistema generó una alerta de riesgo alto
    And el panel SSOMA mantiene conexión con el sistema
    When el sistema envía la alerta al panel
    Then el panel muestra la unidad, el conductor, el nivel de riesgo, la hora y la ubicación
    And el panel ordena las alertas por prioridad de riesgo
    And el panel emite un aviso sonoro

  @AT-06-2
  Scenario: AT-06-2 Esc. 2 (CF)
    Given el supervisor SSOMA recibe una alerta de riesgo alto en su panel
    When el supervisor atiende la alerta
    Then el supervisor identifica la unidad en riesgo e inicia una acción preventiva en menos de 2 minutos
    And el tiempo se mide en las pruebas con supervisores

  @AT-06-3
  Scenario: AT-06-3 Esc. 3 (EX)
    Given el panel SSOMA pierde la conexión con el sistema
    When el panel deja de recibir alertas
    Then el panel muestra el mensaje «Sin conexión»
    And el panel sincroniza las alertas pendientes cuando la conexión se restablece
