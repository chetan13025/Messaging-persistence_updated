@CustomTemplate

Feature: CustomTemplate API testing

Scenario: To verify that creating new Contexts
    Given I generate request body using "generateContexts"
    When I send a "POST" request to endpoint "/contexts"
    Then The response status code should be 201
    

  Scenario: To verify that creating new Sender
    Given I generate request body using "generateSender"
    When I send a "POST" request to endpoint "/senders"
    Then The response status code should be 201
    

  Scenario: To verify that creating new Message
    Given I generate request body using "generateMessage"
    When I send a "POST" request to endpoint "/messages"
    Then The response status code should be 201

Scenario: To verify that creating new Customtemplate
Given I generate request body using "generateCustomTemplate"
When I send a "POST" request to endpoint "/customTemplates"
Then The response status code should be 201
Then I capture DB snapshot for collection "custom_template"
Then Validate API DB for db "messaging_persistence_piqa" collection "custom_template" excludingEverywhere "messagesender,messagemessageid,messageactiontype,messagecreateddate,messagestatustype,messageconversationid,messagesubject,messageattachmentscounter,messagebody,messagetransactionmessagedataid,messagecustomtemplateid,messagemessagefolderid" excludeFromRequest "id,createddate"

Scenario: To verify that fetched all data
When I send a "GETALL" request to endpoint "/customTemplates"
Then The response status code should be 200


Scenario: To veirfy that GET with ID fetched correct data
When I send a "GETWITHID" request to endpoint "/customTemplates"
Then The response status code should be 200


Scenario: To verify that after PUT request data should get update in DataBase
Given I generate request body using "generateCustomTemplate"
When I send a "PUT" request to endpoint "/customTemplates"
Then The response status code should be 200
Then I capture DB snapshot for collection "custom_template"
Then Validate API DB for db "messaging_persistence_piqa" collection "custom_template" excludingEverywhere "messagesender,messagemessageid,messageactiontype,messagecreateddate,messagestatustype,messageconversationid,messagesubject,messageattachmentscounter,messagebody,messagetransactionmessagedataid,messagecustomtemplateid,messagemessagefolderid" excludeFromRequest "id,createddate"


Scenario: To verify that after PATCH request data should get update in DataBase
Given I generate request body using "generateCustomTemplate"
When I send a "PATCH" request to endpoint "/customTemplates"
Then The response status code should be 200
Then I capture DB snapshot for collection "custom_template"
Then Validate API DB for db "messaging_persistence_piqa" collection "custom_template" excludingEverywhere "messagesender,messagemessageid,messageactiontype,messagecreateddate,messagestatustype,messageconversationid,messagesubject,messageattachmentscounter,messagebody,messagetransactionmessagedataid,messagecustomtemplateid,messagemessagefolderid" excludeFromRequest "id,createddate"


Scenario: To verify that after DELETE request data should get removed form DataBase
When I send a "DELETE" request to endpoint "/customTemplates"
Then The response status code should be 204



