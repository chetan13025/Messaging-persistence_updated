@WhoReplied
Feature: WhoReplied API testing

  Scenario: To verify that creating new WhoReplied
    Given I generate request body using "generateWhoReplied"
    When I send a "POST" request to endpoint "/whoReplieds"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "who_replied"
    Then Validate API DB for db "messaging_persistence_piqa" collection "who_replied" excludingEverywhere "null" excludeFromRequest "id"

  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/whoReplieds"
    Then The response status code should be 200

  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/whoReplieds"
    Then The response status code should be 200

  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateWhoReplied"
    When I send a "PUT" request to endpoint "/whoReplieds"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "who_replied"
    Then Validate API DB for db "messaging_persistence_piqa" collection "who_replied" excludingEverywhere "null" excludeFromRequest "id"

  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateWhoReplied"
    When I send a "PATCH" request to endpoint "/whoReplieds"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "who_replied"
    Then Validate API DB for db "messaging_persistence_piqa" collection "who_replied" excludingEverywhere "null" excludeFromRequest "id"

    Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/whoReplieds"
    Then The response status code should be 204
