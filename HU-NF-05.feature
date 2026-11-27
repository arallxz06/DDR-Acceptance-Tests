@HU-NF-05
Feature: HU-NF-05 · Proteger los datos del conductor
  # Especificación de pruebas; no implica ejecución.

  @AT-NF05-1
  Scenario: AT-NF05-1 Esc. 1 (CF)
    Given existen los roles conductor, supervisor SSOMA, administrador de flota y técnico de mantenimiento IoT
      | rol |
      | conductor |
      | supervisor SSOMA |
      | administrador de flota |
      | técnico de mantenimiento IoT |
    When un usuario inicia sesión
    Then el sistema le permite ver solo la información de su rol

  @AT-NF05-2
  Scenario: AT-NF05-2 Esc. 3 (EX)
    Given un usuario no tiene permiso para ver los datos de un conductor
    When el usuario solicita esos datos
    Then el sistema deniega el acceso
    And el sistema registra el intento en una bitácora auditable

