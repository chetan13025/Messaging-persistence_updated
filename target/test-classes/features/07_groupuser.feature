@GroupUser

Feature: GroupUser API testing

Scenario: To verify that creating new GroupUser
Given I generate request body using "generateGroupUser"
When I send a "POST" request to endpoint "/groupUsers"
Then The response status code should be 201
Then I capture DB snapshot for collection "group_user"
Then Validate API DB for db "messaging_persistence_piqa" collection "group_user" excludingEverywhere "null" excludeFromRequest "id,removed"

Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/groupUsers"
Then The response status code should be 200

Scenario: To verify that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/groupUsers"
Then The response status code should be 200
Then I capture DB snapshot for collection "group_user"


Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateGroupUser"
When I send a "PUT" request to endpoint "/groupUsers"
Then The response status code should be 200
Then I capture DB snapshot for collection "group_user"
Then Validate path id for "PUT"
Then Validate API DB for db "messaging_persistence_piqa" collection "group_user" excludingEverywhere "null" excludeFromRequest "id,removed"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateGroupUser"
When I send a "PATCH" request to endpoint "/groupUsers"
Then The response status code should be 200
Then I capture DB snapshot for collection "group_user"
Then Validate path id for "PATCH"
Then Validate API DB for db "messaging_persistence_piqa" collection "group_user" excludingEverywhere "null" excludeFromRequest "id,removed"


Scenario: To verify that after DELETE request data should get removed from DAtaBase
When I send a "DELETE" request to endpoint "/groupUsers"
Then The response status code should be 204





