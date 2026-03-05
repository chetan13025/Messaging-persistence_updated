Feature: ActivityAction API testing

  @ActivityAction
  Scenario: To verify that after POST creating new ActivityTypes
    Given I generate request body using "generateActivityType"
    When I send a "POST" request to endpoint "/activityTypes"
    Then The response status code should be 201

  @ActivityAction
  Scenario: To verify that after POST new ActivityValue
    Given I generate request body using "generateActivityValue"
    When I send a "POST" request to endpoint "/activityValues"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "activity_value"

  @ActivityAction
  Scenario: To verify that after POST new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @ActivityAction
  Scenario: To verify that after POST new MetadataKey
    Given I generate request body using "generateMetadataKey"
    When I send a "POST" request to endpoint "/metadataKeys"
    Then The response status code should be 201

  @ActivityAction
  Scenario: To verify that after POST new MetadataValue
    Given I generate request body using "generateMetadataValue"
    When I send a "POST" request to endpoint "/metadataValues"
    Then The response status code should be 201

  @ActivityAction
  Scenario: To verify that after POST ActivityAction
    Given I generate request body using "generateActivityAction"
    When I send a "POST" request to endpoint "/activityActions"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "activity_action"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_action" excludingEverywhere "activityValue.activityType,activityValue.isOnlyUserId,activityValue.value,activityValue.activityActionId,metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,activityUserId,activityvalueactivitytypeid,activityvalueactivitytypename,activityvalueactivitytypecontextid,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue,activityvalueid,metadatavalueid" excludeFromRequest "id"

  @ActivityAction
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/activityActions"
    Then The response status code should be 200

  @ActivityAction
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/activityActions"
    Then The response status code should be 200

  @ActivityAction
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateActivityAction"
    When I send a "PUT" request to endpoint "/activityActions"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_action"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_action" excludingEverywhere "activityValue.activityType,activityValue.isOnlyUserId,activityValue.value,activityValue.activityActionId,metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,activityUserId,activityvalueactivitytypeid,activityvalueactivitytypename,activityvalueactivitytypecontextid,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue,activityvalueid,metadatavalueid" excludeFromRequest "id"

  @ActivityAction
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateActivityAction"
    When I send a "PATCH" request to endpoint "/activityActions"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_action"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_action" excludingEverywhere "activityValue.activityType,activityValue.isOnlyUserId,activityValue.value,activityValue.activityActionId,metadataValue.metadataKey,metadataValue.metadataDate,metadataValue.parentValueId,metadataValue.value,metadataValue.metadataMessageDataId,metadataValue.activityActionId,activityUserId,activityvalueactivitytypeid,activityvalueactivitytypename,activityvalueactivitytypecontextid,metadatavaluemetadatakeyid,metadatavaluemetadatakeycontextid,metadatavaluemetadatakeycontextidentifier,metadatavaluemetadatakeycontextname,metadatavaluemetadatakeycontextisenabledmultirolefolder,metadatavaluemetadatakeykeyvalue,activityvalueid,metadatavalueid" excludeFromRequest "id"

  @ActivityAction
  Scenario: To verify that after DELETE request data should get removed in DataBase
    When I send a "DELETE" request to endpoint "/activityActions"
    Then The response status code should be 204

  @Neagative_scenarioes_for_ActivityAction_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/activityActions"
    Then The response status code should be 200

  @Neagative_scenarioes_for_ActivityAction_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateActivityAction"
    When I send a "PUT" request to endpoint "/activityActions"
    Then The response status code should be 200
