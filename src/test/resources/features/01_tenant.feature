@Tenant
Feature: Tenant API testing

  Scenario: To verify that creating new Tenant
    Given I generate request body using "generateTenant"
    When I send a "POST" request to endpoint "/tenants"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "tenant"
    Then Validate API DB for db "messaging_persistence_piqa" collection "tenant" excludingEverywhere "null" excludeFromRequest "id,created_date"

  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/tenants"
    Then The response status code should be 200

  Scenario: To verify that GET with ID fetched Correct data
    When I send a "GETWITHID" request to endpoint "/tenants"
    Then The response status code should be 200

  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateTenant"
    When I send a "PUT" request to endpoint "/tenants"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "tenant"
    Then Validate API DB for db "messaging_persistence_piqa" collection "tenant" excludingEverywhere "null" excludeFromRequest "id,created_date"

  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateTenant"
    When I send a "PATCH" request to endpoint "/tenants"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "tenant"
    Then Validate API DB for db "messaging_persistence_piqa" collection "tenant" excludingEverywhere "null" excludeFromRequest "id,created_date"

    
    
    Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/tenants"
    Then The response status code should be 204
