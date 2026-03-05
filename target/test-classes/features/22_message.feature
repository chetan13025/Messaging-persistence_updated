Feature: Message API testing

  @Message
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @Message
  Scenario: To verify that after POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201

  @Message
  Scenario: To verify that after POST new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "message"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId,messageId,transactionMessageDataId,customTemplateId,messageFolderId,parent_message_id,parentmessage" excludeFromRequest "id,createddate"

  @Message
  Scenario: T o verify that fetched all data
    When I send a "GETALL" request to endpoint "/messages"
    Then The response status code should be 200

  @Message
  Scenario: To  verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messages"
    Then The response status code should be 200

  @Message
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessage"
    When I send a "PUT" request to endpoint "/messages"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId,messageId,transactionMessageDataId,customTemplateId,messageFolderId,parent_message_id,parentmessage" excludeFromRequest "id,createdDate"

  @Message
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessage"
    When I send a "PATCH" request to endpoint "/messages"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message" excludingEverywhere "sender.aliasName,sender.groupSenderId,sender.roleName,sender.contextId,sender.entityId,sender.type,sender.senderUserId,sender.messageId,messageId,transactionMessageDataId,customTemplateId,messageFolderId,parent_message_id,parentmessage" excludeFromRequest "id,createdDate"

  @Message
  Scenario: To  verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messages"
    Then The response status code should be 204

  @Neagative_scenarioes_for_Message_entity
  Scenario: To  verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/messages"
    Then The response status code should be 200

  @Neagative_scenarioes_for_Message_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMessage"
    When I send a "PUT" request to endpoint "/messages"
    Then The response status code should be 200
