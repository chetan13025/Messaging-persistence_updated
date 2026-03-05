Feature: MessagingGroup API testing

  @MessagingGroup
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "context"

  @MessagingGroup
  Scenario: To verify that after POST new MessagingGroup
    Given I generate request body using "generateMessagingGroup"
    When I send a "POST" request to endpoint "/messagingGroups"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

  @MessagingGroup
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/messagingGroups"
    Then The response status code should be 200

  @MessagingGroup
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messagingGroups"
    Then The response status code should be 200

  @MessagingGroup
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessagingGroup"
    When I send a "PUT" request to endpoint "/messagingGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

  @MessagingGroup
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessagingGroup"
    When I send a "PATCH" request to endpoint "/messagingGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "messaging_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "messaging_group" excludingEverywhere "null" excludeFromRequest "id,removed"

  @MessagingGroup
  Scenario: To verify that after DELETE request daata should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messagingGroups"
    Then The response status code should be 204

  @Neagative_scenarioes_for_MessagingGroup_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/messagingGroups"
    Then The response status code should be 200

  @Neagative_scenarioes_for_MessagingGroup_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMessagingGroup"
    When I send a "PUT" request to endpoint "/messagingGroups"
    Then The response status code should be 200
