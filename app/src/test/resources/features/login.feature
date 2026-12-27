Feature: Login candidate

Background:
    Given url baseUrl

Scenario: Login with valid creds
    Given path "api" , "v1", "auth", "login"
    And request registration.valid_email
    When method POST
    Then status 200
    * def accesstoken = response.access_token