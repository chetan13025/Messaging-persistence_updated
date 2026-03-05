Feature: TransactionMessageData API testing

  @TransactionMessageData
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @TransactionMessageData
  Scenario: To verify that after POST new TransactionKey
    Given I generate request body using "generateTransactionKey"
    When I send a "POST" request to endpoint "/transactionKeys"
    Then The response status code should be 201

  @TransactionMessageData
  Scenario: To verify that after POST new TransactionValue
    Given I generate request body using "generateTransactionValue"
    When I send a "POST" request to endpoint "/transactionValues"
    Then The response status code should be 201

  @TransactionMessageData
  Scenario: To verify that after POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "sender"

  @TransactionMessageData
  Scenario: To verify that after POST new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201

  @TransactionMessageData
  Scenario: To verify that after POST new TransactionMessageData
    Given I generate request body using "generateTransactionMessageData"
    When I send a "POST" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "transaction_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_message_data" excludingEverywhere "transactionValue.transactionKey,transactionValue.value,transactionValue.transactionMessageDataId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,transactionvaluetransactionkeyid,transactionvaluetransactionkeycontextid,transactionvaluetransactionkeycontextidentifier,transactionvaluetransactionkeycontextname,transactionvaluetransactionkeycontextisenabledmultirolefolder,transactionvaluetransactionkeykeyvalue,messagesenderid,messagesenderaliasname,messagesendergroupsenderid,messagesenderrolename,messagesendercontextid,messagesenderentityid,messagesendertype,messageparentmessage" excludeFromRequest "id"

  @TransactionMessageData
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200

  @TransactionMessageData
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200

  @TransactionMessageData
  Scenario: To verify that afrer PUT request data should get update in DataBase
    Given I generate request body using "generateTransactionMessageData"
    When I send a "PUT" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "transaction_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_message_data" excludingEverywhere "transactionValue.transactionKey,transactionValue.value,transactionValue.transactionMessageDataId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,transactionvaluetransactionkeyid,transactionvaluetransactionkeycontextid,transactionvaluetransactionkeycontextidentifier,transactionvaluetransactionkeycontextname,transactionvaluetransactionkeycontextisenabledmultirolefolder,transactionvaluetransactionkeykeyvalue,messagesenderid,messagesenderaliasname,messagesendergroupsenderid,messagesenderrolename,messagesendercontextid,messagesenderentityid,messagesendertype,messageparentmessage" excludeFromRequest "id"

  @TransactionMessageData
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateTransactionMessageData"
    When I send a "PATCH" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "transaction_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_message_data" excludingEverywhere "transactionValue.transactionKey,transactionValue.value,transactionValue.transactionMessageDataId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,transactionvaluetransactionkeyid,transactionvaluetransactionkeycontextid,transactionvaluetransactionkeycontextidentifier,transactionvaluetransactionkeycontextname,transactionvaluetransactionkeycontextisenabledmultirolefolder,transactionvaluetransactionkeykeyvalue,messagesenderid,messagesenderaliasname,messagesendergroupsenderid,messagesenderrolename,messagesendercontextid,messagesenderentityid,messagesendertype,messageparentmessage" excludeFromRequest "id"

  @TransactionMessageData
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 204

  @Neagative_scenarioes_for_TransactionMessageData_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200

  @Neagative_scenarioes_for_TransactionMessageData_entity
  Scenario: To verify that afrer PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateTransactionMessageData"
    When I send a "PUT" request to endpoint "/transactionMessageDatas"
    Then The response status code should be 200
