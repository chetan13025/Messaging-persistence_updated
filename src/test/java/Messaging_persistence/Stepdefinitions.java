package Messaging_persistence;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Statement;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import com.aventstack.extentreports.ExtentTest;
import com.aventstack.extentreports.markuputils.CodeLanguage;
import com.aventstack.extentreports.markuputils.MarkupHelper;
import com.fasterxml.jackson.databind.ObjectMapper;

import DataCreate.DataCreate;
import core.EntityContext;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import io.restassured.response.Response;
import reports.ExtentCucumberListener;
import validators.ApiDataValidator;

public class Stepdefinitions {
	 private Response response;
	    private String requestBody;
	    private String lastApiEndpoint;   // ex: PATCH /groupUsers/4


	    private static final ObjectMapper OM = new ObjectMapper();
	    private static final int MAX_LOG_BODY_LENGTH = 8 * 1024;
	    
	    private static final String JDBC_URL = "jdbc:mysql://10.10.2.45:3306";
	    private static final String DB_NAME  = "messaging_persistence_piqa";
	    private static final String DB_USER  = "root";
	    private static final String DB_PASS  = "dhi123";
	    private static final ThreadLocal<String> SAVED_ID = new ThreadLocal<>();

	    private static void setSavedId(String id) { SAVED_ID.set(id); }
	    private static String getSavedId() { return SAVED_ID.get(); }
	    private static void clearSavedId() { SAVED_ID.remove(); }
	    private void logToExtent(String action, String reqBody, Response resp) {
	        ExtentTest current = ExtentCucumberListener.getCurrentScenario();
	        if (current == null) {
	            return;
	        }

	        // safe action
	        if (action == null || action.trim().isEmpty()) action = "API Call";
	        current.info("Action: " + action);

	        // Request body logging
	        if (reqBody != null && !reqBody.trim().isEmpty()) {
	            String prettyReq = tryPretty(reqBody);
	            prettyReq = truncateIfNeeded(prettyReq);
	            current.info("Request Payload:");
	            current.info(MarkupHelper.createCodeBlock(prettyReq, CodeLanguage.JSON));
	        }

	        // Response summary
	        if (resp == null) {
	            current.warning("Response: null");
	            return;
	        }

	        try {
	            long respTime = resp.getTime();
	            current.info("Response Time (ms): " + respTime);
	        } catch (Exception ignored) {}

	        String body = "";
	        try {
	            body = resp.getBody() == null ? "" : resp.getBody().asString();
	        } catch (Exception e) {
	            body = "";
	        }

	        if (body == null || body.trim().isEmpty()) {
	            current.info("Response Body: (empty)");
	        } else {
	            String prettyResp = tryPretty(body);
	            prettyResp = truncateIfNeeded(prettyResp);
	            current.info("Response Body:");
	            current.info(MarkupHelper.createCodeBlock(prettyResp, CodeLanguage.JSON));
	        }

	        // Auto-save ID from response if present (store into ThreadLocal SAVED_ID)
	        try {
	            String id = null;
	            try { id = resp.jsonPath().getString("id"); } catch (Exception ignored) {}
	            if (isEmpty(id)) {
	                try { id = resp.jsonPath().getString("_id"); } catch (Exception ignored) {}
	            }
	            if (isEmpty(id)) {
	                try { id = resp.jsonPath().getString("data.id"); } catch (Exception ignored) {}
	            }
	            if (!isEmpty(id)) {
	                setSavedId(id);
	                current.pass("ID: " + id);
	            }
	        } catch (Exception e) {
	            current.warning("Could not extract ID from response: " + e.getMessage());
	        }
	    }

	    public static void captureDBsnapshot(String tableName, String action) {

	        ExtentTest current = ExtentCucumberListener.getCurrentScenario();
	        if (current == null) return;

	        // 🔥 AUTO fetch the last created/updated ID for this table
//	        String highlightId = EntityContext.get(tableName);
	        String highlightId = EntityContext.get(canonicalEntityKey(tableName));


	        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS);
	             Statement stmt = conn.createStatement();
//	             ResultSet rs = stmt.executeQuery("SELECT * FROM `" + DB_NAME + "`.`" + tableName + "` LIMIT 1000"))
	        		ResultSet rs = stmt.executeQuery(
	        			    "SELECT * FROM (" +
	        			    "SELECT * FROM `" + DB_NAME + "`.`" + tableName + "` ORDER BY id DESC LIMIT 5" +
	        			    ") AS lastFive ORDER BY id ASC"
	        			)){

	            ResultSetMetaData meta = rs.getMetaData();
	            int colCount = meta.getColumnCount();

	            StringBuilder html = new StringBuilder("<table border='1' style='border-collapse:collapse;'>");

	            html.append("<tr style='background-color:#f2f2f2;'>");
	            for (int i = 1; i <= colCount; i++) {
	                html.append("<th>").append(meta.getColumnName(i)).append("</th>");
	            }
	            html.append("</tr>");

	            while (rs.next()) {

	                String currentId = rs.getString("id");

	                // 🔥 Highlight the matching row
	                html.append(currentId != null && currentId.equals(highlightId)
	                        ? "<tr style='background-color:#90EE90;font-weight:bold;'>"
	                        : "<tr>");

	                for (int i = 1; i <= colCount; i++) {
	                    html.append("<td>").append(rs.getString(i)).append("</td>");
	                }
	                html.append("</tr>");
	            }

	            html.append("</table>");

	            current.info("📊 Database Snapshot after: " + action);
	            current.info(html.toString());

	        } catch (Exception e) {
	            current.warning("⚠ Failed to capture DB snapshot: " + e.getMessage());
	        }
	    }

	    private void validatePathIdVsResponseId(String endpointWithId, Response resp) {

	        if (endpointWithId == null || resp == null) return;

	        // extract ID from path
	        String[] parts = endpointWithId.split("/");
	        String pathId = parts[parts.length - 1];

	        if (!pathId.matches("\\d+")) return;   // skip if not numeric id

	        try {
	            String respId = resp.jsonPath().getString("id");
	            if (respId != null && !respId.equals(pathId)) {
	                throw new AssertionError(
	                    "❌ PATH ID (" + pathId + ") does NOT match RESPONSE ID (" + respId + ")"
	                );
	            }
	        } catch (Exception ignored) {}
	    }

	    // ---------------- GENERATOR ----------------
	    @Given("I generate request body using {string}")
	    public void i_generate_request_body_using_method(String methodName) {

	        switch (methodName) {

	            case "generateTenant":
	                requestBody = DataCreate.generateTenantJson();
	                break;
	            case "generateConversation":
	                requestBody = DataCreate.generateConversationJson();
	                break;
	            case "generateActivityType":
	                requestBody = DataCreate.generateActivityTypeJson();
	                break;
	            case "generateContexts":
	                requestBody = DataCreate.generateContextsJson();
	                break;
	            case "generateFlag":
	                requestBody = DataCreate.generateFlagJson();
	                break;
	            case "generateFolderType":
	                requestBody = DataCreate.generateFolderTypeJson();
	                break;
	            case "generateGroupUser":
	                requestBody = DataCreate.generateGroupUserJson();
	                break;
	            case "generateScopeConfiguration":
	                requestBody = DataCreate.generateScopeConfigurationJson();
	                break;
	            case "generateMetadataGroup":
	                requestBody = DataCreate.generateMetadataGroupJson();
	                break;
	            case "generateUserFolder":
	                requestBody = DataCreate.generateUserFolderJson();
	                break;
	            case "generateWhoReplied":
	                requestBody = DataCreate.generateWhoRepliedJson();
	                break;
	            case "generateAttachment":
	                requestBody = DataCreate.generateAttachmentJson();
	                break;
//
//	            // ---------- CHAINED ----------
//	            
	            case "generateTransactionKey":
	                requestBody = DataCreate.generateTransactionKeyJson(
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
//	                
	            case "generateTransactionValue":
	                requestBody = DataCreate.generateTransactionValueJson(
	                        Integer.parseInt(EntityContext.get("transaction_key")),
	                        Integer.parseInt(EntityContext.get("context")));
	                break;
	            case "generateTransactionValuePUT":
	                requestBody = DataCreate.generateTransactionValuePUTJson(
	                        Integer.parseInt(EntityContext.get("transaction_key")),
	                        Integer.parseInt(EntityContext.get("context")));
	                break;
//
	            case "generateFolder":
	                requestBody = DataCreate.generateFolderJson(
	                        Integer.parseInt(EntityContext.get("folder_type")));                   
	                break;
//
	            case "generateFolderRole":
	                requestBody = DataCreate.generateFolderRoleJson(
	                        Integer.parseInt(EntityContext.get("Folder")),
	                        Integer.parseInt(EntityContext.get("folder_type")));
	                break;

	         
	                
	                
	            case "generateSender":
	                requestBody = DataCreate.generateSendersJson(
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateSenderUser":
	                requestBody = DataCreate.generateSenderUserJson(
	                		Integer.parseInt(EntityContext.get("Sender")));
	                break;
	                
	            case "generateSubjectConversation":
	                requestBody = DataCreate.generateSubjectConversationsJson(
	                		Integer.parseInt(EntityContext.get("Conversation")));
	                break;
	                
	            case "generateMetadataKey":
	                requestBody = DataCreate.generateMetadataKeyJson(
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateMetadataValue":
	                requestBody = DataCreate.generateMetadataValueJson(
	                		Integer.parseInt(EntityContext.get("metadata_key")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateActivityValue":
	                requestBody = DataCreate.generateActivityValueJson(
	                		Integer.parseInt(EntityContext.get("activity_type")));
	                break;
	                
	            case "generateActivityAction":
	                requestBody = DataCreate.generateActivityActionJson(
	                		Integer.parseInt(EntityContext.get("activity_value")),
	                		Integer.parseInt(EntityContext.get("metadata_value")),
	                		Integer.parseInt(EntityContext.get("activity_type")),
	                		Integer.parseInt(EntityContext.get("metadata_key")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateActivityUser":
	                requestBody = DataCreate.generateActivityUserJson(
	                		Integer.parseInt(EntityContext.get("activity_action")),
	                		Integer.parseInt(EntityContext.get("activity_value")),
	                		Integer.parseInt(EntityContext.get("activity_type")),
	                		Integer.parseInt(EntityContext.get("Context")),
	                		Integer.parseInt(EntityContext.get("metadata_value")),
	                		Integer.parseInt(EntityContext.get("metadata_key")));
	                break;

	                
	            case "generateMessage":
	                requestBody = DataCreate.generateMessageJson(
	                		Integer.parseInt(EntityContext.get("sender")));
	                break;
	                
	            case "generateMessageFolder":
	                requestBody = DataCreate.generateMessageFolderJson(
	                		Integer.parseInt(EntityContext.get("flag")),
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("folder")),
	                		Integer.parseInt(EntityContext.get("sender")),
	                		Integer.parseInt(EntityContext.get("Context")),
	                		Integer.parseInt(EntityContext.get("folder_type")));
	                break;
	                
	            case "generateMessageLocking":
	                requestBody = DataCreate.generateMessageLockingJson(
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateMessagingGroup":
	                requestBody = DataCreate.generateMessagingGroupJson(
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateMetadataMessageData":
	                requestBody = DataCreate.generateMetadataMessageDataJson(
	                		Integer.parseInt(EntityContext.get("metadata_value")),
	                		Integer.parseInt(EntityContext.get("metadata_key")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateRecentFolder":
	                requestBody = DataCreate.generateRecentFolderJson(
	                		Integer.parseInt(EntityContext.get("folder")),
	                		Integer.parseInt(EntityContext.get("folder_type")));
	                break;
	                
	            case "generateRecipient":
	                requestBody = DataCreate.generateRecipientJson(
	                		Integer.parseInt(EntityContext.get("Context")),
	                		Integer.parseInt(EntityContext.get("message")));
	                break;
	                
	            case "generateReferenceLastOpenMessage":
	                requestBody = DataCreate.generateReferenceLastOpenMessageJson(
	                		Integer.parseInt(EntityContext.get("folder")),
	                		Integer.parseInt(EntityContext.get("folder_type")),
	                		Integer.parseInt(EntityContext.get("message_folder")),
	                		Integer.parseInt(EntityContext.get("flag")),
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("sender")));
	                break;
	                
	            case "generateRelevantMetadata":
	                requestBody = DataCreate.generateRelevantMetadataJson(
	                		Integer.parseInt(EntityContext.get("metadata_key")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateTransactionMessageData":
	                requestBody = DataCreate.generateTransactionMessageDataJson(
	                		Integer.parseInt(EntityContext.get("transaction_value")),
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("transaction_key")),
	                		Integer.parseInt(EntityContext.get("Context")),
	                		Integer.parseInt(EntityContext.get("sender")));
	                break;
	                
	            case "generateUserConversation":
	                requestBody = DataCreate.generateUserConversationJson(
	                		Integer.parseInt(EntityContext.get("folder")),
	                		Integer.parseInt(EntityContext.get("message_folder")),
	                		Integer.parseInt(EntityContext.get("Conversation")),
	                		Integer.parseInt(EntityContext.get("folder_type")),
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("flag")),
	                		Integer.parseInt(EntityContext.get("sender")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;
	                
	            case "generateCustomTemplate":
	                requestBody = DataCreate.generateCustomTemplateJson(
	                		Integer.parseInt(EntityContext.get("message")),
	                		Integer.parseInt(EntityContext.get("sender")),
	                		Integer.parseInt(EntityContext.get("Context")));
	                break;

	            default:
	                throw new RuntimeException("Unknown JSON generator: " + methodName);
	        }
	    }

	    // ---------------- GENERIC CRUD ----------------
	    @When("^I send a \"([^\"]*)\" request to endpoint \"([^\"]*)\"(?: with id \"([^\"]*)\")?$")
	    public void i_send_request_to_endpoint(String httpMethod, String endpoint, String ID) {

	        if ("AUTO".equalsIgnoreCase(ID)) ID = null;

	        boolean needsId = httpMethod.equalsIgnoreCase("PUT")
	                || httpMethod.equalsIgnoreCase("PATCH")
	                || httpMethod.equalsIgnoreCase("DELETE")
	                || httpMethod.equalsIgnoreCase("GETWITHID");

	        if ((ID == null || ID.isEmpty()) && needsId) {
//	            ID = EntityContext.get(endpoint); // 🔥 dynamic parent lookup
	        	String parentKey = inferEntityKeyFromEndpoint(endpoint);
	        	ID = EntityContext.get(parentKey);

	        }

	        String finalEndpoint = (ID == null || ID.isEmpty()) ? endpoint : endpoint + "/" + ID;

	        switch (httpMethod.toUpperCase()) {

	        case "POST":
	            response = Helper.Post(endpoint, requestBody);

	            String newId = null;
	            try { newId = response.jsonPath().getString("id"); } catch (Exception ignored) {}

	            logToExtent("POST " + finalEndpoint, requestBody, response);

	            if(newId != null) {
	                String autoKey = inferEntityKeyFromEndpoint(endpoint);

	                if(!ENTITY_CONTEXT_IGNORE.contains(autoKey)) {
	                    EntityContext.save(autoKey, newId);   // 🔥 UNIVERSAL AUTO-WIRE
	                }
	            }
	                break;

	            case "PUT":
	                response = Helper.Put(finalEndpoint, requestBody, ID);
	                logToExtent("PUT " + finalEndpoint, requestBody, response);
	                lastApiEndpoint = "PUT " + finalEndpoint;   // 🔥 store exact call
	                break;

	            case "PATCH":
	                response = Helper.Patch(finalEndpoint, requestBody, ID);
	                logToExtent("PATCH " + finalEndpoint, requestBody, response);
	                lastApiEndpoint = "PATCH " + finalEndpoint;   // 🔥 store exact call

//	                validatePathIdVsResponseId(finalEndpoint, response);
	                break;

	            case "DELETE":
	                response = Helper.Delete(finalEndpoint, ID);
	                logToExtent("DELETE " + finalEndpoint, requestBody, response);
	                break;

	            case "GETALL":
	                response = Helper.GetAll(endpoint);
	                logToExtent("GETALL " + finalEndpoint, requestBody, response);
	                break;

	            case "GETWITHID":
	                response = Helper.GetwithID(finalEndpoint, ID);
	                logToExtent("GETWITHID " + finalEndpoint, requestBody, response);
	                lastApiEndpoint = "GETWITHID " + finalEndpoint;   // 🔥 store exact call
	                break;

	            default:
	                throw new IllegalArgumentException("Invalid HTTP method: " + httpMethod);
	        }
	    }

	    
	    @Then("I capture DB snapshot for collection {string}")
	    public void i_capture_db_snapshot_for_collection(String collectionName) {
	        captureDBsnapshot(collectionName, "After API Call");
	    }
	    // ---------------- ASSERTIONS ----------------
	    @Then("The response status code should be {int}")
	    public void ActivityAction(Integer statusCode) {
	        assertEquals("Unexpected status code. Response: " + response.getBody().asString(), statusCode.intValue(),
	                response.getStatusCode());
	    }

	    @Then("The response should contain {string}")
	    public void the_response_should_contain(String key) {
	        String resp = response.getBody().asString();
	        assertTrue("Response does not contain key: " + key + ". Response: " + resp, resp.contains(key));
	    }

	    // ---------------- DB VALIDATION ----------------
	    @Then("Validate API DB for db {string} collection {string} excludingEverywhere {string} excludeFromRequest {string}")
	    public void validate_api_db_with_excludes_and_fail(String dbName, String collectionName,
	                                                       String excludingEverywhereCsv, String excludeFromRequestCsv) throws Exception {

	        ExtentTest current = ExtentCucumberListener.getCurrentScenario();
	        if (current != null) {
	            current.info("DB=" + dbName + " Collection=" + collectionName);
	        }

	        boolean ok = ApiDataValidator.validate(
	                requestBody,
	                response.getBody().asString(),
	                dbName,
	                collectionName,
	                parseCsv(excludeFromRequestCsv),
	                parseCsv(excludingEverywhereCsv));

	        if (!ok) throw new AssertionError("API ↔ DB validation failed.");
	    }

	    
	    @Then("Validate path id for {string}")
	    public void validate_path_id_for_method(String method) {

	        if (response == null)
	            throw new AssertionError("No API response available.");

	        if (lastApiEndpoint == null)
	            throw new AssertionError("No API endpoint tracked for validation.");

	        if (!lastApiEndpoint.toUpperCase().startsWith(method.toUpperCase()))
	            throw new AssertionError("Current API action is not a " + method + " call.");

	        String endpointWithId = lastApiEndpoint.substring(method.length()).trim();

	        validatePathIdVsResponseId(endpointWithId, response);
	    }


	    
	    
	    // ---------------- HELPERS ----------------
	    private String[] parseCsv(String csv) {
	        if (csv == null || csv.trim().isEmpty() || csv.equals("-")) return new String[0];
	        return Arrays.stream(csv.split(",")).map(String::trim).toArray(String[]::new);
	        
	        
	    }
	    private String tryPretty(String json) {
	        if (isEmpty(json)) return json == null ? "" : json;
	        try {
	            ObjectMapper mapper = new ObjectMapper();
	            Object obj = mapper.readValue(json, Object.class);
	            return mapper.writerWithDefaultPrettyPrinter().writeValueAsString(obj);
	        } catch (Exception e) {
	            return json;
	        }
	    }
	    private boolean isEmpty(String s) {
	        return s == null || s.trim().isEmpty();
	    }
	    private String truncateIfNeeded(String s) {
	        if (s == null) return s;
	        if (s.length() <= MAX_LOG_BODY_LENGTH) return s;
	        return s.substring(0, MAX_LOG_BODY_LENGTH) + "\n\n...[truncated, length=" + s.length() + "]";
	    }
	    private static String inferEntityKeyFromEndpoint(String endpoint) {

	        if (endpoint == null) return null;

	        String e = endpoint.split("\\?")[0];

	        String[] parts = e.split("/");

	        for (int i = parts.length - 1; i >= 0; i--) {
	            if (!parts[i].isEmpty()) {
	                return canonicalEntityKey(parts[i]);
	            }
	        }
	        return canonicalEntityKey(e);
	    }

	    private static final Set<String> ENTITY_CONTEXT_IGNORE =
	            new HashSet<>(Arrays.asList(
	                    "tenants",
	                    "conversations",
	                    "contexts",
	                    "flags"
	                   
	            ));
	    
	    private static String canonicalEntityKey(String raw) {

	        if (raw == null) return null;

	        // Remove slashes
	        String k = raw.replace("/", "").trim();

	        // camelCase → snake_case
	        k = k.replaceAll("([a-z])([A-Z])", "$1_$2");

	        // remove plural
	        if (k.endsWith("s")) k = k.substring(0, k.length() - 1);

	        return k.toLowerCase();
	    }


	}