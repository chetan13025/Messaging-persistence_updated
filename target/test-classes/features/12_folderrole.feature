@FolderRole

Feature: FolderRole API testing


Scenario: To verify that creating new FolderType
Given I generate request body using "generateFolderType"
When I send a "POST" request to endpoint "/folderTypes"
Then The response status code should be 201
Then I capture DB snapshot for collection "folder_type"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder_type" excludingEverywhere "null" excludeFromRequest "id"

Scenario: To verify that creating new Folder
Given I generate request body using "generateFolder"
When I send a "POST" request to endpoint "/folders"
Then The response status code should be 201
Then I capture DB snapshot for collection "folder"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder" excludingEverywhere "folderType.label,folderType.value" excludeFromRequest "id,removed"

Scenario: To verify  creating new FolderRole
Given I generate request body using "generateFolderRole"
When I send a "POST" request to endpoint "/folderRoles"
Then The response status code should be 201
Then I capture DB snapshot for collection "folder_role"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder_role" excludingEverywhere "folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderType.id,folder.folderType.label,folder.folderType.value" excludeFromRequest "id"


Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/folderRoles"
Then The response status code should be 200

Scenario: To verify that GET with ID fetched Correct data
When I send a "GETWITHID" request to endpoint "/folderRoles"
Then The response status code should be 200

Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateFolderRole"
When I send a "PUT" request to endpoint "/folderRoles"
Then The response status code should be 200
Then I capture DB snapshot for collection "folder_role"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder_role" excludingEverywhere "folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderType.id,folder.folderType.label,folder.folderType.value" excludeFromRequest "id"

Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateFolderRole"
When I send a "PATCH" request to endpoint "/folderRoles"
Then The response status code should be 200
Then I capture DB snapshot for collection "folder_role"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder_role" excludingEverywhere "folder.removed,folder.parentFolderId,folder.hasChildren,folder.scope,folder.name,folder.nextFolderId,folder.userId,folder.folderType.id,folder.folderType.label,folder.folderType.value" excludeFromRequest "id"

 Scenario: To verify that after DELETE request data should get removed from DataBase
 When I send a "DELETE" request to endpoint "/folderRoles"
 Then The response status code should be 204
 
 
