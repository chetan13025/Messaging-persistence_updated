@SubjectConversations

Feature: SubjectConversation API testing


Scenario: To verify that creating new Conversation
Given I generate request body using "generateConversation"
When I send a "POST" request to endpoint "/conversations"
Then The response status code should be 201
Then I capture DB snapshot for collection "conversation"


Scenario: To verify that creating new SubjectConversation
Given I generate request body using "generateSubjectConversation"
When I send a "POST" request to endpoint "/subjectConversations"
Then The response status code should be 201
Then I capture DB snapshot for collection "subject_conversation"
Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"

Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/subjectConversations"
Then The response status code should be 200


Scenario: To verify that GET with ID fetched correct data 
When I send a "GETWITHID" request to endpoint "/subjectConversations"
Then The response status code should be 200

Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateSubjectConversation"
When I send a "PUT" request to endpoint "/subjectConversations"
Then The response status code should be 200
Then I capture DB snapshot for collection "subject_conversation"
Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateSubjectConversation"
When I send a "PATCH" request to endpoint "/subjectConversations"
Then The response status code should be 200
Then I capture DB snapshot for collection "subject_conversation"
Then Validate API DB for db "messaging_persistence_piqa" collection "subject_conversation" excludingEverywhere "null" excludeFromRequest "id"


Scenario: To verify that after DELETE request data should get removed form DataBase
When I send a "DELETE" request to endpoint "/subjectConversations"
Then The response status code should be 204




