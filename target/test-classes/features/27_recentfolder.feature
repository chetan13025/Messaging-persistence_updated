Feature: RecentFolder API testing

  @RecentFolder
  Scenario: To verify that after POST new FolderType
    Given I generate request body using "generateFolderType"
    When I send a "POST" request to endpoint "/folderTypes"
    Then The response status code should be 201

  @RecentFolder
  Scenario: To verify that after POST new Folder
    Given I generate request body using "generateFolder"
    When I send a "POST" request to endpoint "/folders"
    Then The response status code should be 201

  @RecentFolder
  Scenario: To verify that after POST new RecentFolder
    Given I generate request body using "generateRecentFolder"
    When I send a "POST" request to endpoint "/recentFolders"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "recent_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "recent_folder" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,folderid" excludeFromRequest "id"

  @RecentFolder
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/recentFolders"
    Then The response status code should be 200

  @RecentFolder
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/recentFolders"
    Then The response status code should be 200

  @RecentFolder
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateRecentFolder"
    When I send a "PUT" request to endpoint "/recentFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "recent_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "recent_folder" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,folderid" excludeFromRequest "id"

  @RecentFolder
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateRecentFolder"
    When I send a "PATCH" request to endpoint "/recentFolders"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "recent_folder"
    Then Validate API DB for db "messaging_persistence_piqa" collection "recent_folder" excludingEverywhere "folder.folderType,folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderRoleId,folder.recentFolderId,folder.messageFolderId,folder.referenceLastOpenMessageId,folder.userConversationId,folderfoldertypeid,folderfoldertypelabel,folderfoldertypevalue,folderid" excludeFromRequest "id"

  @RecentFolder
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/recentFolders"
    Then The response status code should be 204

  @Neagative_scenarioes_for_RecentFolder_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/recentFolders"
    Then The response status code should be 200

  @Neagative_scenarioes_for_RecentFolder_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateRecentFolder"
    When I send a "PUT" request to endpoint "/recentFolders"
    Then The response status code should be 200
