Feature: UserConversation API testing

  @UserConversation
  Scenario: To verify that after POST new Flag
    Given I generate request body using "generateFlag"
    When I send a "POST" request to endpoint "/flags"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new FolderType
    Given I generate request body using "generateFolderType"
    When I send a "POST" request to endpoint "/folderTypes"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new Folder
    Given I generate request body using "generateFolder"
    When I send a "POST" request to endpoint "/folders"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "context"

  @UserConversation
  Scenario: To verify that after POST new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "sender"

  @UserConversation
  Scenario: To verify that after POST new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new MessageFolder
    Given I generate request body using "generateMessageFolder"
    When I send a "POST" request to endpoint "/messageFolders"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new Conversation
    Given I generate request body using "generateConversation"
    When I send a "POST" request to endpoint "/conversations"
    Then The response status code should be 201

  @UserConversation
  Scenario: To verify that after POST new UserConversation
    Given I generate request body using "generateUserConversation"
    When I send a "POST" request to endpoint "/userConversations"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "user_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "user_conversation" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,messageFolder.flag,messageFolder.message,messageFolder.folder,messageFolder.toGroupId,messageFolder.conversationId,messageFolder.sourceFolderId,messageFolder.lockedByUserId,messageFolder.forwardedBy,messageFolder.foreverRemoved,messageFolder.contextId,messageFolder.userId,messageFolder.subjectConversationId,messageFolder.forwardDate,messageFolder.inOutType,messageFolder.createdDate,messageFolder.removed,messageFolder.isLocked,messageFolder.roleName,messageFolder.wasRead,messageFolder.referenceLastOpenMessageId,messageFolder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,messagefolderflagid,messagefolderflagcodecolor,messagefolderflagname,messagefoldermessageid,messagefoldermessagesenderid,messagefoldermessagesenderaliasname,messagefoldermessagesendergroupsenderid,messagefoldermessagesenderrolename,messagefoldermessagesendercontextid,messagefoldermessagesenderentityid,messagefoldermessagesendertype,messagefoldermessageparentmessage,messagefoldermessagemessageid,messagefoldermessageactiontype,messagefoldermessagecreateddate,messagefoldermessagestatustype,messagefoldermessageconversationid,messagefoldermessagesubject,messagefoldermessageattachmentscounter,messagefoldermessagebody,messagefolderfolderid,messagefolderfolderfoldertypeid,messagefolderfolderfoldertypelabel,messagefolderfolderfoldertypevalue,messagefolderfolderremoved,messagefolderfolderparentfolderid,messagefolderfolderhaschildren,messagefolderfolderscope,messagefolderfoldername,messagefolderfoldernextfolderid,messagefolderfolderuserid" excludeFromRequest "id,createdDate,removed"

  @UserConversation
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/userConversations"
    Then The response status code should be 200

  @UserConversation
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/userConversations"
    Then The response status code should be 200

  @UserConversation
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateUserConversation"
    When I send a "PUT" request to endpoint "/userConversations"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "user_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "user_conversation" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,messageFolder.flag,messageFolder.message,messageFolder.folder,messageFolder.toGroupId,messageFolder.conversationId,messageFolder.sourceFolderId,messageFolder.lockedByUserId,messageFolder.forwardedBy,messageFolder.foreverRemoved,messageFolder.contextId,messageFolder.userId,messageFolder.subjectConversationId,messageFolder.forwardDate,messageFolder.inOutType,messageFolder.createdDate,messageFolder.removed,messageFolder.isLocked,messageFolder.roleName,messageFolder.wasRead,messageFolder.referenceLastOpenMessageId,messageFolder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,messagefolderflagid,messagefolderflagcodecolor,messagefolderflagname,messagefoldermessageid,messagefoldermessagesenderid,messagefoldermessagesenderaliasname,messagefoldermessagesendergroupsenderid,messagefoldermessagesenderrolename,messagefoldermessagesendercontextid,messagefoldermessagesenderentityid,messagefoldermessagesendertype,messagefoldermessageparentmessage,messagefoldermessagemessageid,messagefoldermessageactiontype,messagefoldermessagecreateddate,messagefoldermessagestatustype,messagefoldermessageconversationid,messagefoldermessagesubject,messagefoldermessageattachmentscounter,messagefoldermessagebody,messagefolderfolderid,messagefolderfolderfoldertypeid,messagefolderfolderfoldertypelabel,messagefolderfolderfoldertypevalue,messagefolderfolderremoved,messagefolderfolderparentfolderid,messagefolderfolderhaschildren,messagefolderfolderscope,messagefolderfoldername,messagefolderfoldernextfolderid,messagefolderfolderuserid" excludeFromRequest "id,createdDate,removed"

  @UserConversation
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateUserConversation"
    When I send a "PATCH" request to endpoint "/userConversations"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "user_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "user_conversation" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,messageFolder.flag,messageFolder.message,messageFolder.folder,messageFolder.toGroupId,messageFolder.conversationId,messageFolder.sourceFolderId,messageFolder.lockedByUserId,messageFolder.forwardedBy,messageFolder.foreverRemoved,messageFolder.contextId,messageFolder.userId,messageFolder.subjectConversationId,messageFolder.forwardDate,messageFolder.inOutType,messageFolder.createdDate,messageFolder.removed,messageFolder.isLocked,messageFolder.roleName,messageFolder.wasRead,messageFolder.referenceLastOpenMessageId,messageFolder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,messagefolderflagid,messagefolderflagcodecolor,messagefolderflagname,messagefoldermessageid,messagefoldermessagesenderid,messagefoldermessagesenderaliasname,messagefoldermessagesendergroupsenderid,messagefoldermessagesenderrolename,messagefoldermessagesendercontextid,messagefoldermessagesenderentityid,messagefoldermessagesendertype,messagefoldermessageparentmessage,messagefoldermessagemessageid,messagefoldermessageactiontype,messagefoldermessagecreateddate,messagefoldermessagestatustype,messagefoldermessageconversationid,messagefoldermessagesubject,messagefoldermessageattachmentscounter,messagefoldermessagebody,messagefolderfolderid,messagefolderfolderfoldertypeid,messagefolderfolderfoldertypelabel,messagefolderfolderfoldertypevalue,messagefolderfolderremoved,messagefolderfolderparentfolderid,messagefolderfolderhaschildren,messagefolderfolderscope,messagefolderfoldername,messagefolderfoldernextfolderid,messagefolderfolderuserid" excludeFromRequest "id,createdDate,removed"

  @UserConversation
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/userConversations"
    Then The response status code should be 204

  @Neagative_scenarioes_for_UserConversation_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/userConversations"
    Then The response status code should be 200

  @Neagative_scenarioes_for_UserConversation_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateUserConversation"
    When I send a "PUT" request to endpoint "/userConversations"
    Then The response status code should be 200
