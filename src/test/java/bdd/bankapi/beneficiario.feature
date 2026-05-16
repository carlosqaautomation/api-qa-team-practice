Feature: Beneficiario

  Background:
    * def reusableToken = call read('classpath:bdd/bankapi/login.feature@token')
    * print reusableToken
    * def tokenLogin = reusableToken.token
    * url 'https://bankapi-n1t8.onrender.com'

  Scenario Outline: Agregar beneficiario
    * def requests = read('classpath:resources/json/bankapi/requests.json')
    * def schemas = read('classpath:resources/json/bankapi/schemas.json')
    Given path 'api/beneficiaries'
    And header Authorization = 'Bearer ' + tokenLogin
    And request requests.beneficiarioRequest
    When method post
    Then status 201
    And match response.data.name == requests.beneficiarioRequest.name
    And match response.data.accountNumber == requests.beneficiarioRequest.accountNumber
    And match response.data.bankName == requests.beneficiarioRequest.bankName
    And match response.data.relationship == requests.beneficiarioRequest.relationship
    And match response == schemas.beneficiarioResponseSchema

    Examples:
    |read('classpath:resources/csv/bankapi/beneficiarios.csv')|