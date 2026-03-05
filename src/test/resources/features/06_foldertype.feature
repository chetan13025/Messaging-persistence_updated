Feature: FolderType API testing

  @FolderType
  Scenario: To verify that after POST request  new FolderType
    Given I generate request body using "generateFolderType"
    When I send a "POST" request to endpoint "/folderTypes"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "folder_type"
    Then Validate API DB for db "messaging_persistence_piqa" collection "folder_type" excludingEverywhere "null" excludeFromRequest "id"

  @FolderType
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/folderTypes"
    Then The response status code should be 200

  @FolderType
  Scenario: To verify that GET with ID fetched coorect data
    When I send a "GETWITHID" request to endpoint "/folderTypes"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "folder_type"

  @FolderType
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateFolderType"
    When I send a "PUT" request to endpoint "/folderTypes"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "folder_type"
    Then Validate API DB for db "messaging_persistence_piqa" collection "folder_type" excludingEverywhere "null" excludeFromRequest "id"

  @FolderType
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateFolderType"
    When I send a "PATCH" request to endpoint "/folderTypes"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "folder_type"
    Then Validate API DB for db "messaging_persistence_piqa" collection "folder_type" excludingEverywhere "null" excludeFromRequest "id"

  @FolderType
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/folderTypes"
    Then The response status code should be 204

  @Neagative_scenarioes_for_FolderType_entity
  Scenario: To verify that GET with ID fetched coorect data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/folderTypes"
    Then The response status code should be 200

  @Neagative_scenarioes_for_FolderType_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateFolderType"
    When I send a "PUT" request to endpoint "/folderTypes"
    Then The response status code should be 200
