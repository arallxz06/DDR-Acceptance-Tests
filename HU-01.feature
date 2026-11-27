@HU-01
Feature: HU-01 · Monitorear señales visuales del conductor
  # Especificación de pruebas; no implica ejecución.

  @AT-01-1
  Scenario: AT-01-1 Esc. 1 (CF)
    Given el conductor inició su turno
    And DDR está activo
    When el conductor conduce con el rostro dentro del campo de la cámara y una visibilidad igual o superior al 50 %
    Then el sistema calcula de forma continua el cierre ocular, los bostezos y el cabeceo
    And el sistema envía los indicadores al módulo de fusión

  @AT-01-2
  Scenario: AT-01-2 Esc. 2 (EX)
    Given DDR está activo
    And la cámara no ve el rostro por baja iluminación, lentes de sol, casco u obstrucción
    When la visibilidad del rostro cae por debajo del 50 %
      | condición | visibilidad |
      | rostro parcialmente visible | 49 % |
    Then el sistema marca el canal visual como «degradado»
    And el sistema informa ese estado al módulo de fusión

