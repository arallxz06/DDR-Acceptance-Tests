@HU-04
Feature: HU-04 · Recibir alertas sonoras, visuales y hápticas
  # Especificación de pruebas; no implica ejecución.

  @AT-04-1
  Scenario: AT-04-1 Esc. 1 (CF)
    Given el sistema calcula un nivel de riesgo «medio» o «alto»
    And el altavoz, la pantalla y el vibrador de la cabina funcionan correctamente
    When el nivel de riesgo pasa a «medio» o «alto»
    Then el sistema emite una alerta sonora, una alerta visual y una vibración en cabina
    And la intensidad de la alerta es proporcional al nivel de riesgo

  @AT-04-2
  Scenario: AT-04-2 Esc. 2 (CF)
    Given el sistema emitió una alerta en cabina
    And el conductor se encuentra conduciendo el camión
    When el conductor atiende la alerta
    Then el conductor reconoce la alerta y ejecuta una acción preventiva en menos de 5 segundos
    And al menos el 70 % de los conductores participantes cumple ese tiempo

  @AT-04-3
  Scenario: AT-04-3 Esc. 3 (EX)
    Given falla el altavoz, la pantalla o el vibrador de la cabina
    When el sistema intenta emitir una alerta
    Then el sistema emite la alerta por los medios que siguen disponibles
    And el sistema registra la falla y notifica al técnico de mantenimiento IoT

