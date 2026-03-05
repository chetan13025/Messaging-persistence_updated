Feature: SubjectConversation API testing

  @SubjectConversations
  Scenario: To verify that after POST new Conversation
    Given I generate request body using "generateConversation"
    When I send a "POST" request to endpoint "/conversations"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "conversation"

  @SubjectConversations
  Scenario: To verify that after POST new SubjectConversation
    Given I generate request body using "generateSubjectConversation"
    When I send a "POST" request to endpoint "/subjectConversations"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "subject_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"

  @SubjectConversations
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/subjectConversations"
    Then The response status code should be 200

  @SubjectConversations
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/subjectConversations"
    Then The response status code should be 200

  @SubjectConversations
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateSubjectConversation"
    When I send a "PUT" request to endpoint "/subjectConversations"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "subject_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"

  @SubjectConversations
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateSubjectConversation"
    When I send a "PATCH" request to endpoint "/subjectConversations"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "subject_conversation"
    Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"

  @SubjectConversations
  Scenario: To verify that after DELETE request data should get removed form DataBase
    When I send a "DELETE" request to endpoint "/subjectConversations"
    Then The response status code should be 204

  @Neagative_scenarioes_for_SubjectConversations_entity
  Scenario: To verify that GET with ID fetched correct data (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/subjectConversations"
    Then The response status code should be 200

  @Neagative_scenarioes_for_SubjectConversations_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateSubjectConversation"
    When I send a "PUT" request to endpoint "/subjectConversations"
    Then The response status code should be 200
