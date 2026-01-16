@MetaDataKey

Feature: MetadataKey API testing

Scenario: To verify that creating new Contexts
Given I generate request body using "generateContexts"
When I send a "POST" request to endpoint "/contexts"
Then The response status code should be 201
Then I capture DB snapshot for collection "context"


Scenario: To verify that creating new MetadataKey
Given I generate request body using "generateMetadataKey"
When I send a "POST" request to endpoint "/metadataKeys"
Then The response status code should be 201
Then I capture DB snapshot for collection "metadata_key"
Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,context.metadataKeyId,context.recipientId,context.transactionKeyId,metadataValueId" excludeFromRequest "id"


Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/metadataKeys"
Then The response status code should be 200


Scenario: To verify that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/metadataKeys"
Then The response status code should be 200
Then I capture DB snapshot for collection "metadata_key"

Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateMetadataKey"
When I send a "PUT" request to endpoint "/metadataKeys"
Then The response status code should be 200
Then I capture DB snapshot for collection "metadata_key"
Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,context.metadataKeyId,context.recipientId,context.transactionKeyId,metadataValueId" excludeFromRequest "id"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateMetadataKey"
When I send a "PATCH" request to endpoint "/metadataKeys"
Then The response status code should be 200
Then I capture DB snapshot for collection "metadata_key"
Then Validate API DB for db "messaging_persistence_piqa" collection "metadata_key" excludingEverywhere "context.identifier,context.name,context.isEnabledMultiRoleFolder,context.metadataKeyId,context.recipientId,context.transactionKeyId,metadataValueId" excludeFromRequest "id"



Scenario: To verify that after DELETE requet data should get removed in DataBase
When I send a "DELETE" request to endpoint "/metadataKeys"
Then The response status code should be 204





