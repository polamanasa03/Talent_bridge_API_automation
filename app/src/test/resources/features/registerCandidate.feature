Feature: RegisterCandidate

Background:
   Given url baseUrl
   And path "api", "v1", "auth", "register"
   
Scenario: Register candidate with valid creds
    And request registration.valid_email
    When method POST
    Then assert responseStatus == 201 || responseStatus == 409
    * if (responseStatus == 201) karate.log('Registration is successful')
    * if (responseStatus == 409) karate.log(response.detail)


@invalid-email
Scenario: Registering candidate with invalid valid_email
    And request registration.invalid_email
    When method POST
    Then status 422


@password-min-limit
Scenario: Registering candidate with invalid password input
    And request registration.password_min_limit
    When method POST
    Then status 422


    
