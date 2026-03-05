Feature: ActivityValue API testing

  @ActivityValue
  Scenario: To verify that after POST creating new ActivityTypes
    Given I generate request body using "generateActivityType"
    When I send a "POST" request to endpoint "/activityTypes"
    Then The response status code should be 201

  @ActivityValue
  Scenario: To verify that after POST new ActivityValue
    Given I generate request body using "generateActivityValue"
    When I send a "POST" request to endpoint "/activityValues"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "activity_value"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_value" excludingEverywhere "activityType.name,activityType.contextId,activityType.activityValueId,activityActionId" excludeFromRequest "id"

  @ActivityValue
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/activityValues"
    Then The response status code should be 200

  @ActivityValue
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/activityValues"
    Then The response status code should be 200

  @ActivityValue
  Scenario: To verify that after PUT request  data should get update in DataBase
    Given I generate request body using "generateActivityValue"
    When I send a "PUT" request to endpoint "/activityValues"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_value"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_value" excludingEverywhere "activityType.name,activityType.contextId,activityType.activityValueId,activityActionId" excludeFromRequest "id"

  @ActivityValue
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateActivityValue"
    When I send a "PATCH" request to endpoint "/activityValues"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "activity_value"
    Then Validate API DB for db "messaging_persistence_piqa" collection "activity_value" excludingEverywhere "activityType.name,activityType.contextId,activityType.activityValueId,activityActionId" excludeFromRequest "id"

  @ActivityValue
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/activityValues"
    Then The response status code should be 204

  @Neagative_scenarioes_for_ActivityValue_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/activityValues"
    Then The response status code should be 200

  @Neagative_scenarioes_for_ActivityValue_entity
  Scenario: To verify that after PUT request  data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateActivityValue"
    When I send a "PUT" request to endpoint "/activityValues"
    Then The response status code should be 200
