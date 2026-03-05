Feature: SenderUser API testing

  @SenderUser
  Scenario: To verify that creating new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "context"
    Then Validate API DB for db "messaging_persistence_piqa" collection "context" excludingEverywhere "metadataKeyId,recipientId,transactionKeyId" excludeFromRequest "id"

  @SenderUser
  Scenario: To verify that after POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "sender"
    Then Validate API DB for db "messaging_persistence_piqa" collection "sender" excludingEverywhere "senderUserId,messageId" excludeFromRequest "id"

  @SenderUser
  Scenario: To verify that after POST new SenderUser
    Given I generate request body using "generateSenderUser"
    When I send a "POST" request to endpoint "/senderUsers"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "sender_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "sender_user" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId" excludeFromRequest "id,removed"

  @SenderUser
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/senderUsers"
    Then The response status code should be 200

  @SenderUser
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/senderUsers"
    Then The response status code should be 200

  @SenderUser
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateSenderUser"
    When I send a "PUT" request to endpoint "/senderUsers"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "sender_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "sender_user" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId" excludeFromRequest "id,removed"

  @SenderUser
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateSenderUser"
    When I send a "PUT" request to endpoint "/senderUsers"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "sender_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "sender_user" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId" excludeFromRequest "id,removed"

  @SenderUser
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/senderUsers"
    Then The response status code should be 204

  @Neagative_scenarioes_for_SenderUser_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/senderUsers"
    Then The response status code should be 200

  @Neagative_scenarioes_for_SenderUser_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateSenderUser"
    When I send a "PUT" request to endpoint "/senderUsers"
    Then The response status code should be 200
