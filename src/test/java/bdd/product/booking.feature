Feature: Booking
  
  Background: 
    * def reusableToken = call read('classpath:bdd/auth/loginAuth.feature@token')
    * print reusableToken
    * def tokenLogin = reusableToken.tokenAuth
    * def body = read('classpath:resources/json/booking/updateBooking.json')

  Scenario: Update booking traditional
    * def id = 2
    * print body
    Given url urlBase
    And path "auth"
    And request { "username" : "admin", "password" : "password123" }
    When method post
    Then status 200
    And match response.token == "#string"
    Given path 'booking', id
    And header Accept = 'application/json'
    And header Cookie = 'token='+ response.token
    And request body.updateBooking
    When method put
    Then status 200


  Scenario: Update boooking reusable
    * def id = 2
    Given url urlBase
    And path 'booking', id
    And header Accept = 'application/json'
    And header Cookie = 'token='+ tokenLogin
    And request body
    When method put
    Then status 200


  Scenario: Delete booking
    * def id = 3
    * print body
    Given url urlBase
    And path 'booking', id
    And header Cookie = 'token='+ tokenLogin
    When method delete
    Then status 201


