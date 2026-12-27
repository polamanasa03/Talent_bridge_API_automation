Feature: Candidate Profile

Background:
    Given url baseUrl
    And path "api" , "v1" , "candidates" , "profile"
    * def userAuth = call read('classpath:features/login.feature')

Scenario: Create and Read Profile
    And header Authorization = 'Bearer ' + userAuth.accesstoken
    And request profile.valid_profile
    When method POST
    Then status 201
    * if (responseStatus == 201) karate.log("Successfully created")
    Then match response contains
    """
    {
        first_name: "#string",
        last_name: "#string",
        phone_number: "#string",
        total_experience_years: "#number"
    }
    """
    Given path "api" , "v1" , "candidates" , "profile"
    And header Authorization = 'Bearer ' + userAuth.accesstoken
    When method GET
    Then status 200

@duplicate-profile
Scenario: Duplicate profile
    And header Authorization = 'Bearer ' + userAuth.accesstoken
    And request profile.valid_profile
    When method POST
    Then status 409
    * if (responseStatus == 409) karate.log(response.detail)

@updated-profile
Scenario: Update the profile
     And header Authorization = 'Bearer ' + userAuth.accesstoken
     And request profile.updated_profile
     When method PUT
     Then assert responseStatus == 200 || responseStatus == 422




