Feature: MessageLocking API testing

  @MessageLocking
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @MessageLocking
  Scenario: To verify that after POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201

  @MessageLocking
  Scenario: To verify that after POST new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201

  @MessageLocking
  Scenario: To verify that after POST new MessageLocking
    Given I generate request body using "generateMessageLocking"
    When I send a "POST" request to endpoint "/messageLockings"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "message_locking"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_locking" excludingEverywhere "null" excludeFromRequest "id"

  @MessageLocking
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/messageLockings"
    Then The response status code should be 200

  @MessageLocking
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messageLockings"
    Then The response status code should be 200

  @MessageLocking
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessageLocking"
    When I send a "PUT" request to endpoint "/messageLockings"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_locking"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_locking" excludingEverywhere "null" excludeFromRequest "id"

  @MessageLocking
  Scenario: to verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessageLocking"
    When I send a "PATCH" request to endpoint "/messageLockings"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_locking"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_locking" excludingEverywhere "null" excludeFromRequest "id"

  @MessageLocking
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messageLockings"
    Then The response status code should be 204

  @Neagative_scenarioes_for_MessageLocking_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/messageLockings"
    Then The response status code should be 200

  @Neagative_scenarioes_for_MessageLocking_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMessageLocking"
    When I send a "PUT" request to endpoint "/messageLockings"
    Then The response status code should be 200
