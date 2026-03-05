Feature: MetadataGroup API testing

  @MetadataGroup
  Scenario: To verify that after POST new MetadataGroup
    Given I generate request body using "generateMetadataGroup"
    When I send a "POST" request to endpoint "/metadataGroups"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "metadata_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_group" excludingEverywhere "null" excludeFromRequest "id"

  @MetadataGroup
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/metadataGroups"
    Then The response status code should be 200

  @MetadataGroup
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/metadataGroups"
    Then The response status code should be 200

  @MetadataGroup
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMetadataGroup"
    When I send a "PUT" request to endpoint "/metadataGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "metadata_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_group" excludingEverywhere "null" excludeFromRequest "id"

  @MetadataGroup
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateMetadataGroup"
    When I send a "PUT" request to endpoint "/metadataGroups"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "metadata_group"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_group" excludingEverywhere "null" excludeFromRequest "id"

  @MetadataGroup
  Scenario: To verify that after DELETE request data should get removed from DataBAse
    When I send a "DELETE" request to endpoint "/metadataGroups"
    Then The response status code should be 204

  @Neagative_scenarioes_for_MetadataGroup_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/metadataGroups"
    Then The response status code should be 200

  @Neagative_scenarioes_for_MetadataGroup_entity
  Scenario: To verify that after PATCH request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMetadataGroup"
    When I send a "PUT" request to endpoint "/metadataGroups"
    Then The response status code should be 200
