@MessagingGroup
Feature: MessagingGroup API testing

  Scenario: To verify that creating new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "context"

  Scenario: To verify that creating new MessagingGroup
    Given I generate request body using "generateMessagingGroup"
    When I send a "POST" request to endpoint "/messagingGroups"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/messagingGroups"
    Then The response status code should be 200

  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messagingGroups"
    Then The response status code should be 200

  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessagingGroup"
    When I send a "PUT" request to endpoint "/messagingGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessagingGroup"
    When I send a "PATCH" request to endpoint "/messagingGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

    
    Scenario: To verify that after DELETE request daata should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messagingGroups"
    Then The response status code should be 204
