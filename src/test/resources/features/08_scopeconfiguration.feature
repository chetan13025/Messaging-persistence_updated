@ScopeConfiguration

Feature: ScopeConfiguration API testing

Scenario: To verify that creating new ScopeConfiguration
Given I generate request body using "generateScopeConfiguration"
When I send a "POST" request to endpoint "/scopeConfigurations"
Then The response status code should be 201
Then I capture DB snapshot for collection "scope_configuration"
Then Validate API DB for db "messaging_persistence_piqa" collection "scope_configuration" excludingEverywhere "null" excludeFromRequest "id"

Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/scopeConfigurations"
Then The response status code should be 200

Scenario: To verify that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/scopeConfigurations"
Then The response status code should be 200
Then Validate path id for "GETWITHID"
Then I capture DB snapshot for collection "scope_configuration"

Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateScopeConfiguration"
When I send a "PUT" request to endpoint "/scopeConfigurations"
Then The response status code should be 200
Then I capture DB snapshot for collection "scope_configuration"
Then Validate path id for "PUT"
Then Validate API DB for db "messaging_persistence_piqa" collection "scope_configuration" excludingEverywhere "null" excludeFromRequest "id"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateScopeConfiguration"
When I send a "PATCH" request to endpoint "/scopeConfigurations"
Then The response status code should be 200
Then I capture DB snapshot for collection "scope_configuration"
Then Validate path id for "PATCH"
Then Validate API DB for db "messaging_persistence_piqa" collection "scope_configuration" excludingEverywhere "null" excludeFromRequest "id"

Scenario: To verify that after DELETE request data should get removed from DataBase
When I send a "DELETE" request to endpoint "/scopeConfigurations"
Then The response status code should be 204




 

