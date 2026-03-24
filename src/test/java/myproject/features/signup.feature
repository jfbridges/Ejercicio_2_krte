@signup
Feature: Validar el correcto funcionamiento del servicio signup del web portal demoblaze

  Background:
    * def mainURL = baseURL

  Scenario: crear un nuevo usuario
    * configure headers = { "Content-Type": "application/json", "Accept":"*/*" }
    * def fullURL = mainURL + '/signup'
    * def new_user =
    """
    {
        "username": "usuarioQA123",
        "password": "123456"
    }
    """
    Given url fullURL
    And request new_user
    When method POST
    Then status 200
    And print response


  Scenario: intentar crear un usuario ya existente
    * configure headers = { "Content-Type": "application/json", "Accept":"*/*" }
    * def fullURL = mainURL + '/signup'
    * def current_User =
    """
    {
        "username": "usuarioQA123",
        "password": "123456"
    }
    """
    Given url fullURL
    And request current_User
    When method POST
    Then status 200
    And match response.errorMessage == 'This user already exist.'

