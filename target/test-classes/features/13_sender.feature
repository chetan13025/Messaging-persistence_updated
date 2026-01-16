@Sender

Feature: Sender API testing

Scenario: To verify that creating new Contexts
Given I generate request body using "generateContexts"
When I send a "POST" request to endpoint "/contexts"
Then The response status code should be 201
Then I capture DB snapshot for collection "context"


Scenario: To verify that creating new Sender
Given I generate request body using "generateSender"
When I send a "POST" request to endpoint "/senders"
Then The response status code should be 201
Then I capture DB snapshot for collection "sender"
Then Validate API DB for db "messaging_persistence_piqa" collection "sender" excludingEverywhere "senderUserId,messageId" excludeFromRequest "id"


Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/senders"
Then The response status code should be 200


Scenario: T verify that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/senders"
Then The response status code should be 200
Then I capture DB snapshot for collection "sender"


Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateSender"
When I send a "PUT" request to endpoint "/senders"
Then The response status code should be 200
Then I capture DB snapshot for collection "sender"
Then Validate API DB for db "messaging_persistence_piqa" collection "sender" excludingEverywhere "senderUserId,messageId" excludeFromRequest "id"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateSender"
When I send a "PATCH" request to endpoint "/senders"
Then The response status code should be 200
Then I capture DB snapshot for collection "sender"
Then Validate API DB for db "messaging_persistence_piqa" collection "sender" excludingEverywhere "senderUserId,messageId" excludeFromRequest "id"


Scenario: To verify that after DELETE request data should get update in DataBase
When I send a "DELETE" request to endpoint "/senders"
Then The response status code should be 204
