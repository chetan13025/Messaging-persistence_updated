@MessageFolder
Feature: MessageFolder API testing

  Scenario: To verify that creating new Flag
    Given I generate request body using "generateFlag"
    When I send a "POST" request to endpoint "/flags"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "flag"

  Scenario: To verify that creating new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "context"

  Scenario: To verify that creating new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "sender"

  Scenario: To verify that creating new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "message"

  Scenario: To verify that creating new FolderType
    Given I generate request body using "generateFolderType"
    When I send a "POST" request to endpoint "/folderTypes"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "folder_type"

  Scenario: To verify that creating new Folder
    Given I generate request body using "generateFolder"
    When I send a "POST" request to endpoint "/folders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "folder"

  Scenario: To verify that creating new MessageFolder
    Given I generate request body using "generateMessageFolder"
    When I send a "POST" request to endpoint "/messageFolders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId" excludeFromRequest "id"

  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/messageFolders"
    Then The response status code should be 200

  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messageFolders"
    Then The response status code should be 200

  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessageFolder"
    When I send a "PUT" request to endpoint "/messageFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId" excludeFromRequest "id"

  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessageFolder"
    When I send a "PATCH" request to endpoint "/messageFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId" excludeFromRequest "id"

    
    Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messageFolders"
    Then The response status code should be 204
