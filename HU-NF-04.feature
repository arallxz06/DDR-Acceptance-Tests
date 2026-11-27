@HU-NF-04
Feature: HU-NF-04 · Emitir alertas aun sin conexión
  # Especificación de pruebas; no implica ejecución.

  @AT-NF04-1
  Scenario: AT-NF04-1 Esc. 1 (CF)
    Given el camión pierde la conexión con el servidor
    And el equipo en cabina funciona correctamente
    When el sistema detecta riesgo de fatiga
    Then el equipo en cabina emite la alerta localmente al conductor
    And el sistema prioriza el aviso en este orden: conductor, supervisor y sistema de registro

  @AT-NF04-2
  Scenario: AT-NF04-2 Esc. 2 (CF)
    Given ocurrieron eventos durante la pérdida de conexión
    And el sistema almacenó esos eventos localmente
    When la conexión con el servidor se restablece
    Then el sistema envía al servidor los eventos almacenados localmente
    And el sistema no pierde ningún evento

