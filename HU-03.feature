@HU-03
Feature: HU-03 · Fusionar señales y calcular el nivel de riesgo
  # Especificación de pruebas; no implica ejecución.

  @AT-03-1
  Scenario: AT-03-1 Esc. 1 (CF)
    Given el canal visual entrega sus indicadores
    And el canal del volante entrega sus indicadores
    When el módulo de fusión recibe los indicadores de ambos canales
    Then el sistema calcula en tiempo real el nivel de riesgo como «bajo», «medio» o «alto»
    And el sistema publica el nivel de riesgo para el módulo de alertas

  @AT-03-2
  Scenario: AT-03-2 Esc. 2 (CF)
    Given el nivel de riesgo actual es «bajo»
    When los indicadores combinados aumentan de forma sostenida durante 10 segundos
    Then el sistema actualiza el nivel de riesgo a «medio» o «alto»
    And el sistema activa el flujo de alertas correspondiente

  @AT-03-3
  Scenario: AT-03-3 Esc. 3 (EX)
    Given ni el canal visual ni el del volante entregan datos
    When transcurren 10 segundos sin indicadores de ningún canal
    Then el sistema no calcula el nivel de riesgo
    And el sistema registra el evento
    And el sistema notifica al supervisor SSOMA que la unidad está «sin monitoreo»

