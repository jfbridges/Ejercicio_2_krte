@login
Feature: Validar el correcto funcionamiento del servicio login del web portal demoblaze

  Background:
    * def mainURL = baseURL

  Scenario: Login con usuario y password correctos
    * configure headers = { "Content-Type": "application/json", "Accept":"*/*" }
    * def fullURL = mainURL + '/login'
    * def valid_user =
    """
    {
        "username": "nuevouser",
        "password": "1234567"
    }
    """
    Given url fullURL
    And request valid_user
    When method POST
    Then status 200
    And print response

  Scenario: Login con usuario o password incorrectos
    * configure headers = { "Content-Type": "application/json", "Accept":"*/*" }
    * def fullURL = mainURL + '/login'
    * def invalid_User =
    """
    {
        "username": "nuevouser",
        "password": "wrongpass"
    }
    """
    Given url fullURL
    And request invalid_User
    When method POST
    Then status 200
    And match response.errorMessage == 'Wrong password.'