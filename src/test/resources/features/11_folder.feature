@Folder

Feature: Folder API testi ng

Scenario: To verify that creating new FolderType
Given I generate request body using "generateFolderType"
When I send a "POST" request to endpoint "/folderTypes"
Then The response status code should be 201


Scenario: To verify that creating new Folder
Given I generate request body using "generateFolder"
When I send a "POST" request to endpoint "/folders"
Then The response status code should be 201
Then I capture DB snapshot for collection "folder"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder" excludingEverywhere "folderType.label,folderType.value" excludeFromRequest "id,removed"


Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/folders"
Then The response status code should be 200

Scenario: To verify that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/folders"
Then The response status code should be 200

Scenario: To verify that after PUt request data should get update in DataBase
Given I generate request body using "generateFolder"
When I send a "PUT" request to endpoint "/folders"
Then The response status code should be 200
Then I capture DB snapshot for collection "folder"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder" excludingEverywhere "folderType.label,folderType.value" excludeFromRequest "id,removed"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateFolder"
When I send a "PATCH" request to endpoint "/folders"
Then The response status code should be 200
Then I capture DB snapshot for collection "folder"
Then Validate API DB for db "messaging_persistence_piqa" collection "folder" excludingEverywhere "folderType.label,folderType.value" excludeFromRequest "id,removed"

Scenario: To verify that after DELETE request data should get removed from DataBase
When I send a "DELETE" request to endpoint "/folders"
Then The response status code should be 204




