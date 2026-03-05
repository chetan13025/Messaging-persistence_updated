Feature: MessageFolder API testing

  @MessageFolder
  Scenario: To verify that after POST new Flag
    Given I generate request body using "generateFlag"
    When I send a "POST" request to endpoint "/flags"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that After POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that after POST new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that after POST new FolderType
    Given I generate request body using "generateFolderType"
    When I send a "POST" request to endpoint "/folderTypes"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that after POST new Folder
    Given I generate request body using "generateFolder"
    When I send a "POST" request to endpoint "/folders"
    Then The response status code should be 201

  @MessageFolder
  Scenario: To verify that after POST new MessageFolder
    Given I generate request body using "generateMessageFolder"
    When I send a "POST" request to endpoint "/messageFolders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId,messagesenderid,messagesenderaliasname,messagesendergroupsenderid,messagesenderrolename,messagesendercontextid,messagesenderentityid,messagesendertype,messageparentmessage,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue" excludeFromRequest "id"

  @MessageFolder
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/messageFolders"
    Then The response status code should be 200

  @MessageFolder
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/messageFolders"
    Then The response status code should be 200

  @MessageFolder
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMessageFolder"
    When I send a "PUT" request to endpoint "/messageFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "folderid,flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId" excludeFromRequest "id"

  @MessageFolder
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMessageFolder"
    When I send a "PATCH" request to endpoint "/messageFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "message_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "message_folder" excludingEverywhere "flag.codeColor,flag.name,flag.messageFolderId,message.sender,message.messageId,message.actionType,message.createdDate,message.statusType,message.conversationId,message.subject,message.attachmentsCounter,message.body,message.transactionMessageDataId,message.customTemplateId,message.messageFolderId,folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,referenceLastOpenMessageId,userConversationId" excludeFromRequest "id"

  @MessageFolder
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/messageFolders"
    Then The response status code should be 204
    
    
    @Neagative_scenarioes_for_MessageFolder_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted) 
    When I send a "GETWITHID" request to endpoint "/messageFolders"
    Then The response status code should be 200
  
    
    
    
    @Neagative_scenarioes_for_MessageFolder_entity
    Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMessageFolder"
    When I send a "PUT" request to endpoint "/messageFolders"
    Then The response status code should be 200
