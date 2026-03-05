Feature: TransactionKey API testing

  @TransactionKey
  Scenario: To verify that after POST request  new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201

  @TransactionKey
  Scenario: To verify that after POST new TransactionKey
    Given I generate request body using "generateTransactionKey"
    When I send a "POST" request to endpoint "/transactionKeys"
    Then The response status code should be 201
    Then I capture DB snapshot for collection "transaction_key"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,contextmetadatakeyid,contextrecipientid,contexttransactionkeyid,transactionvalueid" excludeFromRequest "id"

  @TransactionKey
  Scenario: To verify that fetched all data
    When I send a "GETALL" request to endpoint "/transactionKeys"
    Then The response status code should be 200

  @TransactionKey
  Scenario: To verify that GET with ID fetched correct data
    When I send a "GETWITHID" request to endpoint "/transactionKeys"
    Then The response status code should be 200

  @TransactionKey
  Scenario: To verify that after PUT request data should get update in DataBase
    Given I generate request body using "generateTransactionKey"
    When I send a "PUT" request to endpoint "/transactionKeys"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "transaction_key"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,contextmetadatakeyid,contextrecipientid,contexttransactionkeyid,transactionvalueid" excludeFromRequest "id"

  @TransactionKey
  Scenario: To verify that after PATCH request data should get update in DataBase
    Given I generate request body using "generateTransactionKey"
    When I send a "PATCH" request to endpoint "/transactionKeys"
    Then The response status code should be 200
    Then I capture DB snapshot for collection "transaction_key"
    Then Validate API DB for db "messaging_persistence_piqa" collection "transaction_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,contextmetadatakeyid,contextrecipientid,contexttransactionkeyid,transactionvalueid" excludeFromRequest "id"

  @TransactionKey
  Scenario: To verify that after DELETE request data should get removed from DataBase
    When I send a "DELETE" request to endpoint "/transactionKeys"
    Then The response status code should be 204

  @Neagative_scenarioes_for_TransactionKey_entity
  Scenario: To verify that GET with ID fetched correct data  (Which is already deleted)
    When I send a "GETWITHID" request to endpoint "/transactionKeys"
    Then The response status code should be 200

  @Neagative_scenarioes_for_TransactionKey_entity
  Scenario: To verify that after PUT request data should get update in DataBase (Which is already deleted)
    Given I generate request body using "generateTransactionKey"
    When I send a "PUT" request to endpoint "/transactionKeys"
    Then The response status code should be 200
