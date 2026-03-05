Feature: MetadataMessageData API testing

  @MetadataMessageData
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @MetadataMessageData
  Scenario: To verify that after POST new MetadataKey
    Given I generate request body using "generateMetadataKey"
    When I send a "POST" request to endpoint "/metadataKeys"
    Then The response status code should be 201

  @MetadataMessageData
  Scenario: To verify that after POST new MetadataValue
    Given I generate request body using "generateMetadataValue"
    When I send a "POST" request to endpoint "/metadataValues"
    Then The response status code should be 201

  @MetadataMessageData
  Scenario: To verify that after POST new MetadataMessageData
    Given I generate request body using "generateMetadataMessageData"
    When I send a "POST" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "metadata_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_message_data" excludingEverywhere "metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue,metadatavalueid" excludeFromRequest "id"

  @MetadataMessageData
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200

  @MetadataMessageData
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200

  @MetadataMessageData
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateMetadataMessageData"
    When I send a "PUT" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "metadata_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_message_data" excludingEverywhere "metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue" excludeFromRequest "id"

  @MetadataMessageData
  Scenario: To verify that afrer PATCH request data should get update in DataBase
    Given I generate request body using "generateMetadataMessageData"
    When I send a "PATCH" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "metadata_message_data"
    Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_message_data" excludingEverywhere "metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue" excludeFromRequest "id"

  @MetadataMessageData
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 204

  @Neagative_scenarioes_for_MetadataMessageData_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200

  @Neagative_scenarioes_for_MetadataMessageData_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateMetadataMessageData"
    When I send a "PUT" request to endpoint "/metadataMessageDatas"
    Then The response status code should be 200
