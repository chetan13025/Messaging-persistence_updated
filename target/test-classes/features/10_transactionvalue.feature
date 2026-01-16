@TransactionValue

Feature: TransactionValue  API testing

Scenario: To verify that creating new Contexts
Given I generate request body using "generateContexts"
When I send a "POST" request to endpoint "/contexts"
Then The response status code should be 201


Scenario: To verify that creating new TransactionKey
Given I generate request body using "generateTransactionKey"
When I send a "POST" request to endpoint "/transactionKeys"
Then The response status code should be 201


Scenario: To verify that creating new TransactionValue
Given I generate request body using "generateTransactionValue"
When I send a "POST" request to endpoint "/transactionValues"
Then The response status code should be 201
Then I capture DB snapshot for collection "transaction_value"
Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_value" excludingEverywhere "transactionKey.keyValue,transactionKey.context.id,transactionKey.context.identifier,transactionKey.context.name,transactionKey.context.isEnabledMultiRoleFolder" excludeFromRequest "id"


Scenario: To verify tha fetched all data 
When I send a "GETALL" request to endpoint "/transactionValues"
Then The response status code should be 200

Scenario: To verify that GET with ID fetched correct data 
When I send a "GETWITHID" request to endpoint "/transactionValues"
Then The response status code should be 200
Then I capture DB snapshot for collection "transaction_value"

Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateTransactionValue"
When I send a "PUT" request to endpoint "/transactionValues"
Then The response status code should be 200
Then I capture DB snapshot for collection "transaction_value"
Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_value" excludingEverywhere "transactionKey.keyValue,transactionKey.context.id,transactionKey.context.identifier,transactionKey.context.name,transactionKey.context.isEnabledMultiRoleFolder" excludeFromRequest "id"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateTransactionValue"
When I send a "PATCH" request to endpoint "/transactionValues"
Then The response status code should be 200
Then I capture DB snapshot for collection "transaction_value"
Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_value" excludingEverywhere "transactionKey.keyValue,transactionKey.context.id,transactionKey.context.identifier,transactionKey.context.name,transactionKey.context.isEnabledMultiRoleFolder" excludeFromRequest "id"

Scenario: To verify that after DELETE request data should get removed from DataBase
When I send a "DELETE" request to endpoint "/transactionValues"
Then The response status code should be 204


