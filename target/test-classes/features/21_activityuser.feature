Feature: ActivityUser API testing

  @ActivityUser
  Scenario: To verify that  after POST creating new ActivityTypes
    Given I generate request body using "generateActivityType"
    When I send a "POST" request to endpoint "/activityTypes"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST new ActivityValue
    Given I generate request body using "generateActivityValue"
    When I send a "POST" request to endpoint "/activityValues"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST new MetadataKey
    Given I generate request body using "generateMetadataKey"
    When I send a "POST" request to endpoint "/metadataKeys"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST new MetadataValue
    Given I generate request body using "generateMetadataValue"
    When I send a "POST" request to endpoint "/metadataValues"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST ActivityAction
    Given I generate request body using "generateActivityAction"
    When I send a "POST" request to endpoint "/activityActions"
    Then The response status code should be 201

  @ActivityUser
  Scenario: To verify that after POST new ActivityUser
    Given I generate request body using "generateActivityUser"
    When I send a "POST" request to endpoint "/activityUsers"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "activity_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_user" excludingEverywhere "activityAction.activityValue,activityAction.metadataValue,activityAction.identifier,activityAction.isCurrent,activityAction.label,activityAction.actionDate,activityAction.activityUserId,activityactionactivityvalueid,activityactionactivityvalueactivitytypeid,activityactionactivityvalueactivitytypename,activityactionactivityvalueactivitytypecontextid,activityactionactivityvalueisonlyuserid,activityactionactivityvaluevalue,activityactionmetadatavalueid,activityactionmetadatavaluemetadatakeyid,activityactionmetadatavaluemetadatakeycontextid,activityactionmetadatavaluemetadatakeycontextidentifier,activityactionmetadatavaluemetadatakeycontextname,activityactionmetadatavaluemetadatakeycontextisenabledmultirolefolder,activityactionmetadatavaluemetadatakeykeyvalue,activityactionmetadatavaluemetadatadate,activityactionmetadatavalueparentvalueid,activityactionmetadatavaluevalue" excludeFromRequest "id"

  @ActivityUser
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/activityUsers"
    Then The response status code should be 200

  @ActivityUser
  Scenario: To verify that GET wit ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/activityUsers"
    Then The response status code should be 200

  @ActivityUser
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateActivityUser"
    When I send a "PUT" request to endpoint "/activityUsers"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_user" excludingEverywhere "activityAction.activityValue,activityAction.metadataValue,activityAction.identifier,activityAction.isCurrent,activityAction.label,activityAction.actionDate,activityAction.activityUserId,activityactionactivityvalueid,activityactionactivityvalueactivitytypeid,activityactionactivityvalueactivitytypename,activityactionactivityvalueactivitytypecontextid,activityactionactivityvalueisonlyuserid,activityactionactivityvaluevalue,activityactionmetadatavalueid,activityactionmetadatavaluemetadatakeyid,activityactionmetadatavaluemetadatakeycontextid,activityactionmetadatavaluemetadatakeycontextidentifier,activityactionmetadatavaluemetadatakeycontextname,activityactionmetadatavaluemetadatakeycontextisenabledmultirolefolder,activityactionmetadatavaluemetadatakeykeyvalue,activityactionmetadatavaluemetadatadate,activityactionmetadatavalueparentvalueid,activityactionmetadatavaluevalue" excludeFromRequest "id"

  @ActivityUser
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateActivityUser"
    When I send a "PATCH" request to endpoint "/activityUsers"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_user"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_user" excludingEverywhere "activityAction.activityValue,activityAction.metadataValue,activityAction.identifier,activityAction.isCurrent,activityAction.label,activityAction.actionDate,activityAction.activityUserId,activityactionactivityvalueid,activityactionactivityvalueactivitytypeid,activityactionactivityvalueactivitytypename,activityactionactivityvalueactivitytypecontextid,activityactionactivityvalueisonlyuserid,activityactionactivityvaluevalue,activityactionmetadatavalueid,activityactionmetadatavaluemetadatakeyid,activityactionmetadatavaluemetadatakeycontextid,activityactionmetadatavaluemetadatakeycontextidentifier,activityactionmetadatavaluemetadatakeycontextname,activityactionmetadatavaluemetadatakeycontextisenabledmultirolefolder,activityactionmetadatavaluemetadatakeykeyvalue,activityactionmetadatavaluemetadatadate,activityactionmetadatavalueparentvalueid,activityactionmetadatavaluevalue" excludeFromRequest "id"

  @ActivityUser
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/activityUsers"
    Then The response status code should be 204

  @Neagative_scenarioes_for_ActivityUser_entity
  Scenario: To verify that GET wit ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/activityUsers"
    Then The response status code should be 200

  @Neagative_scenarioes_for_ActivityUser_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateActivityUser"
    When I send a "PUT" request to endpoint "/activityUsers"
    Then The response status code should be 200
