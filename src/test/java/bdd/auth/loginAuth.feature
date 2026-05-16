Feature: Booking Auth

  @token @auth
  Scenario: Create token
    Given url urlBase
    And path "auth"
    And request { "username" : "admin", "password" : "password123" }
    When method post
    Then status 200
    And match response.token == "#string"
    * def tokenAuth = response.token

  @invalid @auth
  Scenario: Credentials Invalid
    Given url urlBase
    And path "auth"
    And request { "username" : "admin", "password" : "password123sdsd" }
    When method post
    Then status 200
    And match response.reason == "Bad credentials"