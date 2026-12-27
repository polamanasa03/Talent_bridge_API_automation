Feature: JobsAPI

Background:
   Given url "http://127.0.0.1:8000/"
   And path "api", "v1", "jobs"

Scenario: Retrienve list of JobsAPI
   When method GET
   Then status 200