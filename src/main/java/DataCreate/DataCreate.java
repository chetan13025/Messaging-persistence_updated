package DataCreate;

import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.UUID;

import com.github.javafaker.Faker;

public class DataCreate {
	private static final Faker faker = new Faker();

	public static String generateTenantJson() {

		String name = faker.name().firstName();

		String json = "{\n" + "  \"name\": \"" + name + "\"\n" + "}";

		return json;
	}

	public static String generateConversationJson() {

		String subject = faker.book().title();
		String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();

		return "{\n" + "  \"createdDate\": \"" + createdDate + "\",\n" + "  \"subject\": \"" + subject + "\"\n" + "}";
	}

	public static String generateActivityTypeJson() {

		String name = faker.name().firstName() + "_" + faker.number().digits(4);
		int contextId = faker.number().numberBetween(1000, 9999);

		return "{\n" + "  \"name\": \"" + name + "\",\n" + "  \"contextId\": " + contextId + "\n" + "}";
	}

	public static String generateContextsJson() {

		String identifier = "ID_" + faker.number().digits(5);
		String name = faker.company().industry();
		boolean isEnabledMultiRoleFolder = faker.bool().bool();

		return "{\n" + "  \"identifier\": \"" + identifier + "\",\n" + "  \"name\": \"" + name + "\",\n"
				+ "  \"isEnabledMultiRoleFolder\": " + isEnabledMultiRoleFolder + "\n" + "}";
	}

	public static String generateFlagJson() {

		String name = faker.color().name() + "_" + faker.number().digits(3);
		String codeColor = faker.color().hex();

		return "{\n" + "  \"name\": \"" + name + "\",\n" + "  \"codeColor\": \"" + codeColor + "\"\n" + "}";
	}

	public static String generateFolderTypeJson() {

		String value = faker.lorem().word() + "_" + faker.number().digits(3);
		String label = faker.company().catchPhrase();

		return "{\n" + "  \"value\": \"" + value + "\",\n" + "  \"label\": \"" + label + "\"\n" + "}";
	}

	public static String generateGroupUserJson() {

		String userId = "usr_" + faker.number().digits(5);
		int groupId = faker.number().numberBetween(1000, 9999);

		return "{\n" + "  \"userId\": \"" + userId + "\",\n" + "  \"groupId\": " + groupId + "\n" + "}";
	}

	public static String generateScopeConfigurationJson() {

		String scope = faker.options().option("PRIMARY", "AUTOMATED", "EXTERNAL", "DEFAULT");
		int contextId = faker.number().numberBetween(1000, 9999);

		return "{\n" + "  \"scope\": \"" + scope + "\",\n" + "  \"contextId\": " + contextId + "\n" + "}";
	}

	public static String generateTransactionKeyJson(int contextId) {
		String identifier = "ID_" + faker.number().digits(5);
		String name = faker.company().industry();
		boolean isEnabledMultiRoleFolder = faker.bool().bool();

		String keyValue = faker.lorem().word() + "_" + faker.number().digits(3);

		return "{\n" + "  \"keyValue\": \"" + keyValue + "\",\n" + "  \"context\": {\n" + "      \"id\": " + contextId +",\n"
				+  "  \"identifier\": \"" + identifier + "\",\n" + "  \"name\": \"" + name + "\",\n"
				+ "  \"isEnabledMultiRoleFolder\": " + isEnabledMultiRoleFolder
				+ "\n" + "  }\n" + "}";
	}

	public static String generateTransactionValueJson(int transactionKeyId, int contextId ) {
		String identifier = "ID_" + faker.number().digits(5);
		String value = faker.lorem().word() + "_" + faker.number().digits(3);
		String keyValue = faker.lorem().word() + "_" + faker.number().digits(3);
		String name = faker.company().industry();
		boolean isEnabledMultiRoleFolder = faker.bool().bool();
		return "{\n" + "  \"value\": \"" + value + "\",\n" + "  \"transactionKey\": {\n" + "      \"id\": "
				+ transactionKeyId + ",\n" + "  \"keyValue\": \"" + keyValue +"\",\n"+  
				"  \"context\": {\n" + "      \"id\": " + contextId +",\n"
				+  "  \"identifier\": \"" + identifier + "\",\n"+ "  \"name\": \"" + name + "\",\n"
						+ "  \"isEnabledMultiRoleFolder\": " + isEnabledMultiRoleFolder +"\n"
				+ " }\n"+ " }\n" + " }";
	}
	public static String generateTransactionValuePUTJson(int transactionKeyId, int contextId ) {
		String identifier = "ID_" + faker.number().digits(5);
		String value = faker.lorem().word() + "_" + faker.number().digits(3);
		String keyValue = faker.lorem().word() + "_" + faker.number().digits(3);

		return "{\n" + "  \"value\": \"" + value + "\",\n" + "  \"transactionKey\": {\n" + "      \"id\": "
				+ transactionKeyId + ",\n" + "  \"keyValue\": \"" + keyValue +"\"\n"+ " }," +
				"  \"context\": {\n" + "      \"id\": " + contextId +",\n"
				+  "  \"identifier\": \"" + identifier + ",\"\n"
				+ " },\n"+ " \"context_id\" : " +contextId +"\n"+" }";
	}

	public static String generateFolderJson(int folderTypeId) {

		String name = faker.app().name() + "_" + faker.number().digits(3);
		String scope = faker.options().option("AUTOMATED", "EXTERNAL", "PRIMARY", "DEFAULT");
		String userId = "usr_" + faker.number().digits(5);
		String value = faker.lorem().word() + "_" + faker.number().digits(3);
		String label = faker.company().catchPhrase();
		int parentFolderId = faker.number().numberBetween(1000, 9999);
		boolean hasChildren = faker.bool().bool();
		int nextFolderId = faker.number().numberBetween(1000, 9999);

		return "{\n" + "  \"name\": \"" + name + "\",\n" + "  \"scope\": \"" + scope + "\",\n" + "  \"userId\": \""
				+ userId + "\",\n" + "  \"parentFolderId\": " + parentFolderId + ",\n" + "  \"hasChildren\": "
				+ hasChildren + ",\n" + "  \"nextFolderId\": " + nextFolderId + ",\n" + "  \"folderType\": {\n"
				+ "      \"id\": " + folderTypeId + ",\n" + "      \"value\": \"" + value + "\",\n" +"      \"label\": \"" + label + "\"\n  }\n" + "}";
	}

//	public static String generateFolderRoleJson(int folderId, int folderTypeId) {
//
//	   
//	    String scope = faker.options().option("AUTOMATED", "EXTERNAL", "PRIMARY", "DEFAULT");
//	    String name = faker.app().name() + "_" + faker.number().digits(3);
//	    String userId = "usr_" + faker.number().digits(5);
//	    String roleName = faker.job().position();
//	    String value = faker.lorem().word() + "_" + faker.number().digits(3);
//
//	    return "{\n"
//	            + "  \"roleName\": \"" + roleName + "\",\n"
//	            + "  \"folder\": {\n"
//	            + "    \"id\": " + folderId + ",\n"
//	            + "    \"folderType\": {\n"
//	            + "      \"id\": " + folderTypeId + ",\n"
//	            +"       \"value\": \"" + value + "\"\n"
//	            + "    },\n"
//	            + "    \"scope\": \"" + scope + "\",\n"
//	            + "    \"name\": \"" + name + "\",\n"
//	            + "    \"userId\": \"" + userId + "\"\n"
//	            + "  }\n"
//	            + "}";
//	}
	public static String generateFolderRoleJson(int folderId, int folderTypeId) {

	    
	    String value = faker.lorem().word() + "_" + faker.number().digits(3);
	    String name = faker.app().name() + "_" + faker.number().digits(3);
	    String userId = "usr_" + faker.number().digits(5);
	    String roleName = faker.job().position();
	    String scope = faker.options().option("EXTERNAL", "PRIMARY", "DEFAULT");
	    String label = faker.company().catchPhrase();
	    int parentFolderId = faker.number().numberBetween(1000, 9999);
	    boolean hasChildren = faker.bool().bool();
	    int nextFolderId = faker.number().numberBetween(1000, 9999);


	    return "{\n"
	            + "  \"folder\": {\n"
	            + "    \"id\": " + folderId + ",\n"
	            + "    \"folderType\": {\n"
	            + "      \"id\": " + folderTypeId + ",\n"
	            + "      \"label\": \""+ label + "\",\n"
	            + "      \"value\": \"" + value + "\"\n"
	            + "    },\n"
	            + "    \"folderType_id\": " + folderTypeId + ",\n"
	            + "    \"removed\": false,\n"
	            + "    \"parentFolderId\": "+ parentFolderId + ",\n"
	            + "    \"hasChildren\": "+ hasChildren + ",\n"
	            + "    \"scope\": \"" + scope + "\",\n"
	            + "    \"name\": \"" + name + "\",\n"
	            + "    \"nextFolderId\": "+ nextFolderId + ",\n"
	            + "    \"userId\": \"" + userId + "\"\n"
	            + "  },\n"
	            + "  \"folder_id\": " + folderId + ",\n"
	            + "  \"roleName\": \"" + roleName + "\"\n"
	            + "}";
	}
	
	
	

	public static String generateSendersJson(int contextId) {

		String aliasName = "alias_" + faker.name().username();
		String groupSenderId = "grp_" + faker.number().digits(6);
		String roleName = faker.job().position();
		String entityId = "entity_" + faker.number().numberBetween(1000, 9999);
		String type = faker.options().option("GROUP", "SYSTEM", "USER");

		return "{\n" + "  \"aliasName\": \"" + aliasName + "\",\n" + "  \"groupSenderId\": \"" + groupSenderId + "\",\n"
				+ "  \"roleName\": \"" + roleName + "\",\n" + "  \"contextId\": " + contextId + ",\n"
				+ "  \"entityId\": \"" + entityId + "\",\n" + "  \"type\": \"" + type + "\"\n" + "}";
	}

	public static String generateSenderUserJson(int senderId) {

		String userId = "usr_" + faker.number().digits(6);

		return "{\n" + "  \"sender\": {\n" + "    \"id\": " + senderId + "\n" + "  },\n" + "  \"userId\": \"" + userId
				+ "\"\n" + "}";
	}

	public static String generateSubjectConversationsJson(int conversationKey) {

		String identifierKey = "id_" + faker.number().digits(6);
		String subject = faker.options().option("Hey there 👋", "Nice to Meet You", "Just Checking In",
				"Let’s Catch Up", "What’s Up?", "Need a Quick Help", "Are You Free Today?", "Don’t Forget Our Plan",
				"Thanks a Lot!", "Sorry About That", "Reached Home Safely", "Good News 🎉", "Can I Ask You Something?",
				"How’s Everyone at Home?", "Quick Update");

		return "{\n" + "  \"identifierKey\": \"" + identifierKey + "\",\n" + "  \"subject\": \"" + subject + "\",\n"
				+ "  \"conversationKey\": \"" + conversationKey + "\"\n" + "}";
	}

	public static String generateMetadataKeyJson(int contextId) {

		String keyValue = "key_" + faker.number().digits(6);
		String identifier = "ID_" + faker.number().digits(5);
		String name = faker.company().industry();
		boolean isEnabledMultiRoleFolder = faker.bool().bool();

		return "{\n" + "  \"context\": {\n" + "    \"id\": " + contextId + ",\n" + "  \"identifier\": \"" + identifier + "\",\n" + "  \"name\": \"" + name + "\",\n"
		+ "  \"isEnabledMultiRoleFolder\": " + isEnabledMultiRoleFolder + "\n"+ "  },\n" + "  \"keyValue\": \""
				+ keyValue + "\"\n" + "}";
	}

	public static String generateMetadataValueJson(int metadataKeyId, int contextId) {

		int parentValueId = faker.number().numberBetween(1000, 9999);
		String metadataDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();// random
		String keyValue = "key_" + faker.number().digits(6);
		String value = faker.lorem().word();
		String identifier = "ID_" + faker.number().digits(5);
		String name = faker.company().industry();
		return "{\n"
        + "  \"metadataKey\": {\n"
        + "    \"id\": " + metadataKeyId + ",\n"
        + "    \"context\": {\n"
        + "      \"id\": " + contextId + ",\n"
        + "      \"identifier\": \"" + identifier + "\",\n"
        + "      \"name\": \"" + name + "\",\n"
        + "      \"isEnabledMultiRoleFolder\": false\n"
        + "    },\n"
        + "    \"context_id\": " + contextId + ",\n"
        + "    \"keyValue\": \"" + keyValue + "\"\n"
        + "  },\n"
        + "  \"metadataKey_id\": " + metadataKeyId + ",\n"
        + "  \"metadataDate\": \"" + metadataDate + "\",\n"
        + "  \"parentValueId\": " + parentValueId + ",\n"
        + "  \"value\": \"" + value + "\"\n"
        + "}";
}

	public static String generateMetadataGroupJson() {

		String metadataKey = "meta_" + faker.number().digits(6);
		int contextId = faker.number().numberBetween(1000, 9999);

		return "{\n" + "  \"metadataKey\": \"" + metadataKey + "\",\n" + "  \"contextId\": " + contextId + "\n" + "}";
	}

	public static String generateActivityValueJson(int activityTypeId) {

		boolean isOnlyUserId = faker.bool().bool();
		String value ="value_" +faker.lorem().word();
		int contextId = faker.number().numberBetween(1000, 9000);
		String name = faker.app().name();
		return "{\n"
        + "  \"activityType\": {\n"
        + "    \"id\": " + activityTypeId + ",\n"
        + "    \"name\": \"" + name + "\",\n"
        + "    \"contextId\": " + contextId + "\n"
        + "  },\n"
        + "  \"activityType_id\": " + activityTypeId + ",\n"
        + "  \"isOnlyUserId\": true,\n"
        + "  \"value\": \"" + value + "\"\n"
        + "}";
}
	public static String generateActivityActionJson(int activityValueId, int metadataValueId, int activityTypeId, int metadataKeyId,int contextId) {

		String identifier = "act_" + faker.number().digits(6);
		boolean isCurrent = faker.bool().bool();
		String label = faker.lorem().word();
		String activityName = faker.app().name();
		 String activityValue ="value_"+ faker.lorem().word();
		 String contextName = faker.company().name();
		 int parentValueId = faker.number().numberBetween(100, 900);
		String actionDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		String metadataDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		return "{\n"
        + "  \"activityValue\": {\n"
        + "    \"id\": " + activityValueId + ",\n"
        + "    \"activityType\": {\n"
        + "      \"id\": " + activityTypeId + ",\n"
        + "      \"name\": \"" + activityName + "\",\n"
        + "      \"contextId\": " + contextId + "\n"
        + "    },\n"
        + "    \"activityType_id\": " + activityTypeId + ",\n"
        + "    \"isOnlyUserId\": true,\n"
        + "    \"value\": \"" + activityValue + "\"\n"
        + "  },\n"
        + "  \"activityValue_id\": " + activityValueId + ",\n"
        + "  \"metadataValue\": {\n"
        + "    \"id\": " + metadataValueId + ",\n"
        + "    \"metadataKey\": {\n"
        + "      \"id\": " + metadataKeyId + ",\n"
        + "      \"context\": {\n"
        + "        \"id\": " + contextId + ",\n"
        + "        \"identifier\": \"" + identifier + "\",\n"
        + "        \"name\": \"" + contextName + "\",\n"
        + "        \"isEnabledMultiRoleFolder\": false\n"
        + "      },\n"
        + "      \"context_id\": " + contextId + ",\n"
        + "      \"keyValue\": \"" + activityValue + "\"\n"
        + "    },\n"
        + "    \"metadataKey_id\": " + metadataKeyId + ",\n"
        + "    \"metadataDate\": \"" + metadataDate + "\",\n"
        + "    \"parentValueId\": " + parentValueId + ",\n"
        + "    \"value\": \"" + activityValue + "\"\n"
        + "  },\n"
        + "  \"metadataValue_id\": " + metadataValueId + ",\n"
        + "  \"identifier\": \"" + identifier + "\",\n"
        + "  \"isCurrent\": true,\n"
        + "  \"label\": \"" + label + "\",\n"
        + "  \"actionDate\": \"" + actionDate + "\"\n"
        + "}";
}

	public static String generateActivityUserJson(int activityActionId, int activityValueId, int activityTypeId,int contextId, int metadataValueId, int metadataKeyId ) {

		String roleName = faker.job().position();
		String userType = faker.options().option("SOURCE_USER", "TARGET_USER"); // constant as per API
		String userId = "usr_" + faker.number().digits(6);
		String activityName = "DHI_"+faker.app().name();
		 String activityValue ="Value_"+ faker.lorem().word();
		 String contextIdentifier = "Context"+faker.lorem().word();
		 String contextName = faker.company().name();
		 String keyValue = faker.lorem().word();
		 String metadataDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		 String metadataValue = faker.lorem().word();
		 String identifier = faker.lorem().word();
		    String label = faker.lorem().word();
		    String actionDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		return "{\n"
        + "  \"activityAction\": {\n"
        + "    \"id\": " + activityActionId + ",\n"
        + "    \"activityValue\": {\n"
        + "      \"id\": " + activityValueId + ",\n"
        + "      \"activityType\": {\n"
        + "        \"id\": " + activityTypeId + ",\n"
        + "        \"name\": \"" + activityName + "\",\n"
        + "        \"contextId\": " + contextId + "\n"
        + "      },\n"
        + "      \"activityType_id\": " + activityTypeId + ",\n"
        + "      \"isOnlyUserId\": false,\n"
        + "      \"value\": \"" + activityValue + "\"\n"
        + "    },\n"
        + "    \"activityValue_id\": " + activityValueId + ",\n"
        + "    \"metadataValue\": {\n"
        + "      \"id\": " + metadataValueId + ",\n"
        + "      \"metadataKey\": {\n"
        + "        \"id\": " + metadataKeyId + ",\n"
        + "        \"context\": {\n"
        + "          \"id\": " + contextId + ",\n"
        + "          \"identifier\": \"" + contextIdentifier + "\",\n"
        + "          \"name\": \"" + contextName + "\",\n"
        + "          \"isEnabledMultiRoleFolder\": false\n"
        + "        },\n"
        + "        \"context_id\": " + contextId + ",\n"
        + "        \"keyValue\": \"" + keyValue + "\"\n"
        + "      },\n"
        + "      \"metadataKey_id\": " + metadataKeyId + ",\n"
        + "      \"metadataDate\": \"" + metadataDate + "\",\n"
        + "      \"parentValueId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
        + "      \"value\": \"" + metadataValue + "\"\n"
        + "    },\n"
        + "    \"metadataValue_id\": " + metadataValueId + ",\n"
        + "    \"identifier\": \"" + identifier + "\",\n"
        + "    \"isCurrent\": true,\n"
        + "    \"label\": \"" + label + "\",\n"
        + "    \"actionDate\": \"" + actionDate + "\"\n"
        + "  },\n"
        + "  \"activityAction_id\": " + activityActionId + ",\n"
        + "  \"roleName\": \"" + roleName + "\",\n"
        + "  \"userType\": \"TARGET_USER\",\n"
        + "  \"userId\": \"" + userId + "\"\n"
        + "}";
}

	public static String generateMessageJson(int senderId) {

		int messageId = faker.number().numberBetween(1000, 9999);
		int conversationId = faker.number().numberBetween(1000, 9999);
		int attachmentsCounter = faker.number().numberBetween(0, 5);
		int transactionMessageDataId = faker.number().numberBetween(1000, 9999);
		int customTemplateId = faker.number().numberBetween(1000, 9999);
		int messageFolderId = faker.number().numberBetween(1000, 9999);
		

		String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		String statusType = faker.options().option("DRAFT", "SENT");
		String actionType = faker.options().option("NEW", "REPLY", "FORWARD", "NO_REPLY");
		String subject = faker.options().option("Hey there 👋", "Just Checking In", "Need a Quick Help", "Good News 🎉",
				"Are You Free Today?", "Let’s Catch Up", "Thanks a Lot!");

		String body = faker.lorem().sentences(2).toString();

		return "{\n" + "  \"sender\": { \"id\": " + senderId + " },\n" + "  \"messageId\": " + messageId + ",\n"
				+ "  \"actionType\": \"" + actionType + "\",\n" + "  \"createdDate\": \"" + createdDate + "\",\n"
				+ "  \"statusType\": \"" + statusType + "\",\n" + "  \"conversationId\": " + conversationId + ",\n"
				+ "  \"subject\": \"" + subject + "\",\n" + "  \"attachmentsCounter\": " + attachmentsCounter + ",\n"
				+ "  \"body\": \"" + body.replace("\"", "") + "\",\n" + "  \"transactionMessageDataId\": "
				+ transactionMessageDataId + ",\n" + "  \"customTemplateId\": " + customTemplateId + ",\n"
				+ "  \"messageFolderId\": " + messageFolderId + "\n" + "}";
	}

	public static String generateMessageFolderJson(int flagId, int messageId, int folderId, int senderId, int contextId, int foldertypeId) {

		int toGroupId = faker.number().numberBetween(1000, 9999);
		int conversationId = faker.number().numberBetween(1000, 9999);
		int sourceFolderId = faker.number().numberBetween(1000, 9999);
		int subjectConversationId = faker.number().numberBetween(1000, 9999);
		int referenceLastOpenMessageId = faker.number().numberBetween(1000, 9999);
		int userConversationId = faker.number().numberBetween(1000, 9999);

		String lockedByUserId = "usr_" + faker.number().digits(6);
		String forwardedBy = "usr_" + faker.number().digits(6);
		String userId = "usr_" + faker.number().digits(6);
		String roleName = faker.job().position();
		String codeColor = faker.color().name();
		String flagName = faker.lorem().word();
		String aliasName = faker.name().username();
		   String groupSenderId = "grp_" + faker.number().digits(5);
		   String entityId = "ent_" + faker.number().digits(5);
		   String subject = faker.options().option(
	                "Order delay apology",
	                "Password reset help",
	                "Payment failed response",
	                "Account verification message",
	                "Delivery update notice",
	                "Refund confirmation",
	                "Welcome message",
	                "Profile update reply"
	        );
		    String folderName = faker.app().name() + "_" + faker.number().digits(3);
		    String folderTypeLabel = faker.app().name();
		    String folderTypeValue = faker.lorem().word();
		String forwardDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		
	
	return "{\n"
    + "  \"flag\": {\n"
    + "    \"id\": " + flagId + ",\n"
    + "    \"codeColor\": \"" + codeColor + "\",\n"
    + "    \"name\": \"" + flagName + "\"\n"
    + "  },\n"
    + "  \"flag_id\": " + flagId + ",\n"
    + "  \"message\": {\n"
    + "    \"id\": " + messageId + ",\n"
    + "    \"sender\": {\n"
    + "      \"id\": " + senderId + ",\n"
    + "      \"aliasName\": \"" + aliasName + "\",\n"
    + "      \"groupSenderId\": \"" + groupSenderId + "\",\n"
    + "      \"roleName\": \"" + roleName + "\",\n"
    + "      \"contextId\": " + contextId + ",\n"
    + "      \"entityId\": \"" + entityId + "\",\n"
    + "      \"type\": \"GROUP\"\n"
    + "    },\n"
    + "    \"sender_id\": " + senderId+ ",\n"
    + "    \"parentMessage\": null,\n"
    + "    \"message_id\": " +messageId + ",\n"
    + "    \"actionType\": \"FORWARD\",\n"
    + "    \"createdDate\": \"" + createdDate + "\",\n"
    + "    \"statusType\": \"SENT\",\n"
    + "    \"conversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "    \"subject\": \"" + subject + "\",\n"
    + "    \"attachmentsCounter\": " + faker.number().numberBetween(1, 10) + ",\n"
    + "    \"body\": \"" + subject + "\"\n"
    + "  },\n"
    + "  \"message_id\": " + messageId + ",\n"
    + "  \"folder\": {\n"
    + "    \"id\": " + folderId + ",\n"
    + "    \"folderType\": {\n"
    + "      \"id\": " + foldertypeId + ",\n"
    + "      \"label\": \"" + folderTypeLabel + "\",\n"
    + "      \"value\": \"" + folderTypeValue + "\"\n"
    + "    },\n"
    + "    \"folderType_id\": " + foldertypeId + ",\n"
    + "    \"removed\": false,\n"
    + "    \"parentFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "    \"hasChildren\": true,\n"
    + "    \"scope\": \"AUTOMATED\",\n"
    + "    \"name\": \"" + folderName + "\",\n"
    + "    \"nextFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "    \"userId\": \"" + userId + "\"\n"
    + "  },\n"
    + "  \"folder_id\": " + folderId + ",\n"
    + "  \"toGroupId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "  \"conversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "  \"sourceFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "  \"lockedByUserId\": \"" + lockedByUserId + "\",\n"
    + "  \"forwardedBy\": \"" + forwardedBy + "\",\n"
    + "  \"foreverRemoved\": false,\n"
    + "  \"contextId\": " + contextId + ",\n"
    + "  \"userId\": \"" + userId + "\",\n"
    + "  \"subjectConversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
    + "  \"forwardDate\": \"" + forwardDate + "\",\n"
    + "  \"inOutType\": \"IN\",\n"
    + "  \"createdDate\": \"" + createdDate + "\",\n"
    + "  \"removed\": false,\n"
    + "  \"isLocked\": false,\n"
    + "  \"roleName\": \"" + roleName + "\",\n"
    + "  \"wasRead\": false\n"
    + "}";
}
	
	
	
	
	
	
	
	
	
	
	

	public static String generateMessageLockingJson(int messageId, int contextId) {

		String triggerName = faker.options().option("MESSAGE_SENT", "MESSAGE_READ", "MESSAGE_DELETED",
				"MESSAGE_ARCHIVED", "MESSAGE_FORWARDED");

		String userId = "usr_" + faker.number().digits(6);

		return "{\n" + "  \"triggerName\": \"" + triggerName + "\",\n" + "  \"messageId\": " + messageId + ",\n"
				+ "  \"contextId\": " + contextId + ",\n" + "  \"userId\": \"" + userId + "\"\n" + "}";
	}

	public static String generateMessagingGroupJson(int contextId) {

		String identifier = "id_" + faker.number().digits(6);
		String name = faker.company().industry();
		String type = faker.options().option("SYSTEM", "USER", "EXTERNAL", "INTERNAL");

		return "{\n" + "  \"identifier\": \"" + identifier + "\",\n" + "  \"name\": \"" + name + "\",\n"
				+ "  \"contextId\": " + contextId + ",\n" + "  \"type\": \"" + type + "\"\n" + "}";
	}

	public static String generateMetadataMessageDataJson(int metadataValueId, int metadataKeyId, int contextId) {

		int messageId = faker.number().numberBetween(1000, 9999);
		String metadataType = faker.options().option("SECONDARY", "MAIN");
		String identifier = faker.lorem().word();
		String name = faker.app().name();
		String keyValue = faker.lorem().word();
		String value = faker.lorem().word();
		int parentValueId = faker.number().numberBetween(1000, 9000);
		String metadataDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		return "{\n"
        + "  \"metadataValue\": {\n"
        + "    \"id\": " + metadataValueId + ",\n"
        + "    \"metadataKey\": {\n"
        + "      \"id\": " + metadataKeyId + ",\n"
        + "      \"context\": {\n"
        + "        \"id\": " + contextId + ",\n"
        + "        \"identifier\": \"" + identifier + "\",\n"
        + "        \"name\": \"" + name + "\",\n"
        + "        \"isEnabledMultiRoleFolder\": true\n"
        + "      },\n"
        + "      \"context_id\": " + contextId + ",\n"
        + "      \"keyValue\": \"" + keyValue + "\"\n"
        + "    },\n"
        + "    \"metadataKey_id\": " + metadataKeyId + ",\n"
        + "    \"metadataDate\": \"" + metadataDate + "\",\n"
        + "    \"parentValueId\": " + parentValueId + ",\n"
        + "    \"value\": \"" + value + "\"\n"
        + "  },\n"
        + "  \"metadataValue_id\": " + metadataValueId + ",\n"
        + "  \"messageId\": " + messageId + ",\n"
        + "  \"metadataType\": \"" + metadataType + "\"\n"
        + "}";
}

	public static String generateRecentFolderJson(int folderId, int folderTypeId) {

		String roleName = faker.job().position();
		String label = faker.lorem().word();
		String userId = "usr_" + faker.number().digits(6);
		String folderTypeLabel = faker.app().name();
		String folderTypeValue = faker.lorem().word();
		int parentFolderId = faker.number().numberBetween(1000, 9000);
		 String name = faker.app().name() + "_" + faker.number().digits(3);
		 int nextFolderId = faker.number().numberBetween(1000, 9000);
		String updatedDateStr = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();

		return "{\n"
        + "  \"folder\": {\n"
        + "    \"id\": " + folderId + ",\n"
        + "    \"folderType\": {\n"
        + "      \"id\": " + folderTypeId + ",\n"
        + "      \"label\": \"" + folderTypeLabel + "\",\n"
        + "      \"value\": \"" + folderTypeValue + "\"\n"
        + "    },\n"
        + "    \"folderType_id\": " +folderTypeId + ",\n"
        + "    \"removed\": true,\n"
        + "    \"parentFolderId\": " + parentFolderId + ",\n"
        + "    \"hasChildren\": false,\n"
        + "    \"scope\": \"EXTERNAL\",\n"
        + "    \"name\": \"" + name + "\",\n"
        + "    \"nextFolderId\": " + nextFolderId + ",\n"
        + "    \"userId\": \"" + userId + "\"\n"
        + "  },\n"
        + "  \"folder_id\": " +folderId + ",\n"
        + "  \"roleName\": \"" + roleName + "\",\n"
        + "  \"label\": \"" + label + "\",\n"
        + "  \"updatedDate\": \"" + updatedDateStr + "\",\n"
        + "  \"userId\": \"" + userId + "\"\n"
        + "}";
}

	public static String generateRecipientJson(int contextId, int messageId) {

		String aliasName = "alias_" + faker.name().username();
		String roleName = faker.job().position();
		String entityId = UUID.randomUUID().toString();
		String level = faker.options().option("CC", "TO", "BCC");
		String type = faker.options().option("USER", "GROUP", "ROLE");
		 String identifier = faker.lorem().word();
		 String name = faker.app().name();
		return "{\n"
        + "  \"context\": {\n"
        + "    \"id\": " + contextId + ",\n"
        + "    \"identifier\": \"" + identifier + "\",\n"
        + "    \"name\": \"" + name + "\",\n"
        + "    \"isEnabledMultiRoleFolder\": false\n"
        + "  },\n"
        + "  \"context_id\": " + contextId + ",\n"
        + "  \"aliasName\": \"" + aliasName + "\",\n"
        + "  \"level\": \"" + level + "\",\n"
        + "  \"roleName\": \"" + roleName + "\",\n"
        + "  \"messageId\": " + messageId + ",\n"
        + "  \"entityId\": \"" + entityId + "\",\n"
        + "  \"type\": \"USER\"\n"
        + "}";
}
	public static String generateReferenceLastOpenMessageJson(int folderId,int foldertypeId, int messageFolderId,int flagId,int messageId, int senderId) {
		String folderTypeLabel = faker.app().name();
	    String folderTypeValue = faker.lorem().word();
	    String folderName = faker.app().name() + "_" + faker.number().digits(3);
	    String userId = "usr_" + faker.number().digits(5);
	    String codeColor = faker.color().name();
	    String flagName = faker.lorem().word();
	    String aliasName = faker.name().username();
	    String groupSenderId = "grp_" + faker.number().digits(5);
	    String roleName = faker.job().position();
	    String entityId = "ent_" + faker.number().digits(5);
	    String subject = faker.lorem().sentence(3);
	    String body = faker.lorem().sentence(8);
	    String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
	    String forwardedBy = faker.name().username();
	    String lockedByUserId = "usr_" + faker.number().digits(5);
	    String forwardDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		
	    return "{\n"
	            + "  \"folder\": {\n"
	            + "    \"id\": " + folderId + ",\n"
	            + "    \"folderType\": {\n"
	            + "      \"id\": " + foldertypeId + ",\n"
	            + "      \"label\": \"" + folderTypeLabel + "\",\n"
	            + "      \"value\": \"" + folderTypeValue + "\"\n"
	            + "    },\n"
	            + "    \"folderType_id\": " +foldertypeId + ",\n"
	            + "    \"removed\": false,\n"
	            + "    \"parentFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"hasChildren\": false,\n"
	            + "    \"scope\": \"EXTERNAL\",\n"
	            + "    \"name\": \"" + folderName + "\",\n"
	            + "    \"nextFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"userId\": \"" + userId + "\"\n"
	            + "  },\n"
	            + "  \"folder_id\": " + folderId + ",\n"
	            + "  \"messageFolder\": {\n"
	            + "    \"id\": " + messageFolderId + ",\n"
	            + "    \"flag\": {\n"
	            + "      \"id\": " + flagId + ",\n"
	            + "      \"codeColor\": \"" + codeColor + "\",\n"
	            + "      \"name\": \"" + flagName + "\"\n"
	            + "    },\n"
	            + "    \"flag_id\": " + flagId + ",\n"
	            + "    \"message\": {\n"
	            + "      \"id\": " + messageId + ",\n"
	            + "      \"sender\": {\n"
	            + "        \"id\": " + senderId + ",\n"
	            + "        \"aliasName\": \"" + aliasName + "\",\n"
	            + "        \"groupSenderId\": \"" + groupSenderId + "\",\n"
	            + "        \"roleName\": \"" + roleName + "\",\n"
	            + "        \"contextId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "        \"entityId\": \"" + entityId + "\",\n"
	            + "        \"type\": \"USER\"\n"
	            + "      },\n"
	            + "      \"sender_id\": " + senderId + ",\n"
	            + "      \"parentMessage\": null,\n"
	            + "      \"message_id\": " + messageId + ",\n"
	            + "      \"actionType\": \"REPLY\",\n"
	            + "      \"createdDate\": \"" + createdDate + "\",\n"
	            + "      \"statusType\": \"SENT\",\n"
	            + "      \"conversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "      \"subject\": \"" + subject + "\",\n"
	            + "      \"attachmentsCounter\": " + faker.number().numberBetween(1, 10) + ",\n"
	            + "      \"body\": \"" + body + "\"\n"
	            + "    },\n"
	            + "    \"message_id\": " + messageId + ",\n"
	            + "    \"folder\": {\n"
	            + "      \"id\": " + folderId + ",\n"
	            + "      \"folderType\": {\n"
	            + "        \"id\": " + foldertypeId + ",\n"
	            + "        \"label\": \"" + faker.app().name() + "\",\n"
	            + "        \"value\": \"" + faker.lorem().word() + "\"\n"
	            + "      },\n"
	            + "      \"folderType_id\": " +foldertypeId + ",\n"
	            + "      \"removed\": false,\n"
	            + "      \"parentFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "      \"hasChildren\": false,\n"
	            + "      \"scope\": \"AUTOMATED\",\n"
	            + "      \"name\": \"" + faker.app().name() + "_" + faker.number().digits(3) + "\",\n"
	            + "      \"nextFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "      \"userId\": \"" + userId + "\"\n"
	            + "    },\n"
	            + "    \"folder_id\": " + folderId + ",\n"
	            + "    \"toGroupId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"conversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"sourceFolderId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"lockedByUserId\": \"" + lockedByUserId + "\",\n"
	            + "    \"forwardedBy\": \"" + forwardedBy + "\",\n"
	            + "    \"foreverRemoved\": false,\n"
	            + "    \"contextId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"userId\": \"" + userId + "\",\n"
	            + "    \"subjectConversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"forwardDate\": \"" + forwardDate + "\",\n"
	            + "    \"inOutType\": \"OUT\",\n"
	            + "    \"createdDate\": \"" + createdDate + "\",\n"
	            + "    \"removed\": false,\n"
	            + "    \"isLocked\": true,\n"
	            + "    \"roleName\": \"" + roleName + "\",\n"
	            + "    \"wasRead\": false\n"
	            + "  },\n"
	            + "  \"messageFolder_id\": " + messageFolderId + "\n"
	            + "}";
	}

	public static String generateRelevantMetadataJson(int metadataKeyId, int contextId) {

		return "{\n" + "  \"metadataKeyId\": " + metadataKeyId + ",\n" + "  \"contextId\": " + contextId + "\n" + "}";
	}

	public static String generateTransactionMessageDataJson(int transactionValueId, int messageId, int transactionKeyId,int contextId,int senderId) {
		String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		String identifier = faker.lorem().word();
		String contextName = faker.app().name();
	    String keyValue = faker.lorem().word();
	    String value = faker.lorem().word();

	    String aliasName = faker.name().username();
	    String groupSenderId = "grp_" + faker.number().digits(5);
	    String roleName = faker.job().position();
	    String subject = faker.lorem().sentence(3);
	    String body = faker.lorem().sentence(8);
	    String entityId = "ent_" + faker.number().digits(5);
		return "{\n"
	            + "  \"transactionValue\": {\n"
	            + "    \"id\": " + transactionValueId + ",\n"
	            + "    \"transactionKey\": {\n"
	            + "      \"id\": " + transactionKeyId + ",\n"
	            + "      \"context\": {\n"
	            + "        \"id\": " + contextId + ",\n"
	            + "        \"identifier\": \"" + identifier + "\",\n"
	            + "        \"name\": \"" + contextName + "\",\n"
	            + "        \"isEnabledMultiRoleFolder\": true\n"
	            + "      },\n"
	            + "      \"context_id\": " + contextId + ",\n"
	            + "      \"keyValue\": \"" + keyValue + "\"\n"
	            + "    },\n"
	            + "    \"transactionKey_id\": " + transactionKeyId + ",\n"
	            + "    \"value\": \"" + value + "\"\n"
	            + "  },\n"
	            + "  \"transactionValue_id\": " + transactionValueId + ",\n"
	            + "  \"message\": {\n"
	            + "    \"id\": " + messageId + ",\n"
	            + "    \"sender\": {\n"
	            + "      \"id\": " + senderId + ",\n"
	            + "      \"aliasName\": \"" + aliasName + "\",\n"
	            + "      \"groupSenderId\": \"" + groupSenderId + "\",\n"
	            + "      \"roleName\": \"" + roleName + "\",\n"
	            + "      \"contextId\": " + faker.number().numberBetween(100, 9000) + ",\n"
	            + "      \"entityId\": \"" + entityId + "\",\n"
	            + "      \"type\": \"GROUP\"\n"
	            + "    },\n"
	            + "    \"sender_id\": " + senderId + ",\n"
	            + "    \"parentMessage\": null,\n"
	            + "    \"message_id\": " + messageId + ",\n"
	            + "    \"actionType\": \"REPLY\",\n"
	            + "    \"createdDate\": \"" + createdDate + "\",\n"
	            + "    \"statusType\": \"SENT\",\n"
	            + "    \"conversationId\": " + faker.number().numberBetween(1000, 9000) + ",\n"
	            + "    \"subject\": \"" + subject + "\",\n"
	            + "    \"attachmentsCounter\": " + faker.number().numberBetween(1, 10) + ",\n"
	            + "    \"body\": \"" + body + "\"\n"
	            + "  },\n"
	            + "  \"message_id\": " + messageId + "\n"
	            + "}";
	}

	public static String generateUserConversationJson(int folderId, int messageFolderId, int conversationId, int folderTypeId, int messageId, int falgId, int senderId,int contextId) {

		int unreadMessages = faker.number().numberBetween(0, 100);
		int messageCounter = faker.number().numberBetween(1, 200);
		int subjectConversationId = faker.number().numberBetween(1000, 9999);
		String conversationStatusType = faker.options().option("READ", "UNREAD");
		String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
		String folderTypeLabel = faker.app().name();
	    String folderTypeValue = faker.lorem().word();
	    String folderName = faker.app().name() + "_" + faker.number().digits(3);
	    String userId = "usr_" + faker.number().digits(5);
	    String codeColor = faker.color().name();
	    String flagName = faker.lorem().word();
	    String aliasName = faker.name().username();
	    String groupSenderId = "grp_" + faker.number().digits(5);
	    String roleName = faker.job().position();
	    String entityId = "ent_" + faker.number().digits(5);
	    String subject = faker.lorem().sentence(3);
	    String body = faker.lorem().sentence(6);
		return "{\n"
        + "  \"folder\": {\n"
        + "    \"id\": " + folderId + ",\n"
        + "    \"folderType\": {\n"
        + "      \"id\": " + folderTypeId + ",\n"
        + "      \"label\": \"" + folderTypeLabel + "\",\n"
        + "      \"value\": \"" + folderTypeValue + "\"\n"
        + "    },\n"
        + "    \"folderType_id\": " + folderTypeId + ",\n"
        + "    \"removed\": false,\n"
        + "    \"parentFolderId\": " + faker.number().numberBetween(100,9000) + ",\n"
        + "    \"hasChildren\": true,\n"
        + "    \"scope\": \"PRIMARY\",\n"
        + "    \"name\": \"" + folderName + "\",\n"
        + "    \"nextFolderId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"userId\": \"" + userId + "\"\n"
        + "  },\n"
        + "  \"folder_id\": " + folderId + ",\n"
        + "  \"messageFolder\": {\n"
        + "    \"id\": " + messageFolderId + ",\n"
        + "    \"flag\": {\n"
        + "      \"id\": " + falgId + ",\n"
        + "      \"codeColor\": \"" + codeColor + "\",\n"
        + "      \"name\": \"" + flagName + "\"\n"
        + "    },\n"
        + "    \"flag_id\": " + falgId + ",\n"
        + "    \"message\": {\n"
        + "      \"id\": " + messageId + ",\n"
        + "      \"sender\": {\n"
        + "        \"id\": " + senderId + ",\n"
        + "        \"aliasName\": \"" + aliasName + "\",\n"
        + "        \"groupSenderId\": \"" + groupSenderId + "\",\n"
        + "        \"roleName\": \"" + roleName + "\",\n"
        + "        \"contextId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "        \"entityId\": \"" + entityId + "\",\n"
        + "        \"type\": \"USER\"\n"
        + "      },\n"
        + "      \"sender_id\": " + senderId + ",\n"
        + "      \"parentMessage\": null,\n"
        + "      \"message_id\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "      \"actionType\": \"NEW\",\n"
        + "      \"createdDate\": \"" + createdDate + "\",\n"
        + "      \"statusType\": \"DRAFT\",\n"
        + "      \"conversationId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "      \"subject\": \"" + subject + "\",\n"
        + "      \"attachmentsCounter\": " + faker.number().numberBetween(1,10) + ",\n"
        + "      \"body\": \"" + body + "\"\n"
        + "    },\n"
        + "    \"message_id\": " + messageId + ",\n"
        + "    \"folder\": {\n"
        + "      \"id\": " + folderId + ",\n"
        + "      \"folderType\": {\n"
        + "        \"id\": " +folderTypeId + ",\n"
        + "        \"label\": \"" + faker.app().name() + "\",\n"
        + "        \"value\": \"" + faker.lorem().word() + "\"\n"
        + "      },\n"
        + "      \"folderType_id\": " +folderTypeId + ",\n"
        + "      \"removed\": false,\n"
        + "      \"parentFolderId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "      \"hasChildren\": true,\n"
        + "      \"scope\": \"EXTERNAL\",\n"
        + "      \"name\": \"" + faker.app().name() + "_" + faker.number().digits(3) + "\",\n"
        + "      \"nextFolderId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "      \"userId\": \"" + userId + "\"\n"
        + "    },\n"
        + "    \"folder_id\": " + folderId + ",\n"
        + "    \"toGroupId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"conversationId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"sourceFolderId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"lockedByUserId\": \"" + userId + "\",\n"
        + "    \"forwardedBy\": \"" + userId + "\",\n"
        + "    \"foreverRemoved\": false,\n"
        + "    \"contextId\": " +contextId + ",\n"
        + "    \"userId\": \"" + userId + "\",\n"
        + "    \"subjectConversationId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"forwardDate\": \"" + createdDate + "\",\n"
        + "    \"inOutType\": \"IN\",\n"
        + "    \"createdDate\": \"" + createdDate + "\",\n"
        + "    \"removed\": false,\n"
        + "    \"isLocked\": false,\n"
        + "    \"roleName\": \"" + roleName + "\",\n"
        + "    \"wasRead\": true\n"
        + "  },\n"
        + "  \"messageFolder_id\": " + messageFolderId + ",\n"
        + "  \"conversationStatusType\": \"UNREAD\",\n"
        + "  \"createdDate\": \"" + createdDate + "\",\n"
        + "  \"removed\": false,\n"
        + "  \"unreadMessages\": " + faker.number().numberBetween(1,9000) + ",\n"
        + "  \"conversationId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "  \"messageCounter\": " + faker.number().numberBetween(1,9000) + ",\n"
        + "  \"subjectConversationId\": " + faker.number().numberBetween(1000,9000) + "\n"
        + "}";
}

	public static String generateUserFolderJson() {

		String folderName = faker.options().option("Inbox", "Starred", "Important", "Family", "Friends", "Work",
				"Archive");

		String userId = "usr_" + faker.number().digits(6);
		String folderDmsId = "dms_" + UUID.randomUUID().toString().substring(0, 8);

		return "{\n" + "  \"folderName\": \"" + folderName + "\",\n" + "  \"userId\": \"" + userId + "\",\n"
				+ "  \"folderDmsId\": \"" + folderDmsId + "\"\n" + "}";
	}
	
	public static String generateWhoRepliedJson() {

        String roleName = faker.job().position();
        int messageId = faker.number().numberBetween(1000, 9999);
        int contextId = faker.number().numberBetween(100, 9999);
        String repliedBy = "usr_" + faker.number().digits(6);

        String repliedDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();

        return "{\n" +
                "  \"roleName\": \"" + roleName + "\",\n" +
                "  \"messageId\": " + messageId + ",\n" +
                "  \"contextId\": " + contextId + ",\n" +
                "  \"repliedBy\": \"" + repliedBy + "\",\n" +
                "  \"repliedDate\": \"" + repliedDate + "\"\n" +
                "}";
    }
	
	public static String generateAttachmentJson() {

        String dmsId = "dms_" + UUID.randomUUID().toString().substring(0, 8);
        int size = faker.number().numberBetween(500, 5000);
        String name = faker.name().firstName();
        int messageId = faker.number().numberBetween(1000, 9999);
        String thumbnailId = "thumb_" + UUID.randomUUID().toString().substring(0, 8);
        String contentType = faker.options().option("jpeg", "png", "pdf");

        return "{\n" +
                "  \"dmsId\": \"" + dmsId + "\",\n" +
                "  \"size\": " + size + ",\n" +
                "  \"name\": \"" + name + "\",\n" +
                "  \"messageId\": " + messageId + ",\n" +
                "  \"thumbnailId\": \"" + thumbnailId + "\",\n" +
                "  \"contentType\": \"" + contentType + "\"\n" +
                "}";
    }
	
	public static String generateCustomTemplateJson(int messageId, int senderId, int contextId) {

        String identifier = "macro_" + faker.number().digits(5);
        int position = faker.number().numberBetween(1, 10000);

        String smallContent = faker.options().option(
                "Order delay apology",
                "Password reset help",
                "Payment failed response",
                "Account verifzication message",
                "Delivery update notice",
                "Refund confirmation",
                "Welcome message",
                "Profile update reply"
        );
        String mediumContent = faker.options().option(
                "Hi, we are checking your issue and will update you shortly.",
                "Your request has been received and is currently under review.",
                "Please try again after some time. Let us know if the issue persists.",
                "Thanks for reaching out. Our support team is looking into this.",
                "We’ve forwarded your concern to the concerned team."
        );

        String largeContent = faker.options().option(
                "Hello, thank you for contacting support. We have received your request and our team is currently reviewing it. You will receive an update shortly. Please feel free to reply to this message if you need any further assistance.",
                "We sincerely apologize for the inconvenience caused. Your issue has been logged and assigned to the concerned team. Our technical specialists are actively working on it and we will notify you once it is resolved.",
                "Thank you for your patience. This message is to confirm that your request has been successfully processed. If you have any further queries, please do not hesitate to contact us.",
                "Your account related concern has been acknowledged. Our team will verify the details and update you within 24 hours."
        );

        String type=faker.options().option("MACRO","MICRO","NANO");
        String createdDate = faker.date().past(15000, java.util.concurrent.TimeUnit.DAYS).toInstant().toString();
        
        String aliasName = faker.name().username();
        String groupSenderId = "grp_" + faker.number().digits(5);
        String roleName = faker.job().position();
        String entityId = "ent_" + faker.number().digits(5);
        String subject = faker.lorem().sentence(3);
        String body = faker.lorem().sentence(8);
        return "{\n"
        + "  \"message\": {\n"
        + "    \"id\": " + messageId + ",\n"
        + "    \"sender\": {\n"
        + "      \"id\": " + senderId + ",\n"
        + "      \"aliasName\": \"" + aliasName + "\",\n"
        + "      \"groupSenderId\": \"" + groupSenderId + "\",\n"
        + "      \"roleName\": \"" + roleName + "\",\n"
        + "      \"contextId\": " + contextId + ",\n"
        + "      \"entityId\": \"" + entityId + "\",\n"
        + "      \"type\": \"GROUP\"\n"
        + "    },\n"
        + "    \"sender_id\": " + senderId + ",\n"
        + "    \"parentMessage\": null,\n"
        + "    \"message_id\": " + messageId + ",\n"
        + "    \"actionType\": \"REPLY\",\n"
        + "    \"createdDate\": \"" + createdDate + "\",\n"
        + "    \"statusType\": \"DRAFT\",\n"
        + "    \"conversationId\": " + faker.number().numberBetween(1000,9000) + ",\n"
        + "    \"subject\": \"" + subject + "\",\n"
        + "    \"attachmentsCounter\": " + faker.number().numberBetween(1,10) + ",\n"
        + "    \"body\": \"" + body + "\"\n"
        + "  },\n"
        + "  \"message_id\": " + messageId + ",\n"
        + "  \"identifier\": \"" + identifier + "\",\n"
        + "  \"largeContent\": \"" + largeContent + "\",\n"
        + "  \"createdDate\": \"" + createdDate + "\",\n"
        + "  \"position\": " + faker.number().numberBetween(1,9000) + ",\n"
        + "  \"smallContent\": \"" + smallContent + "\",\n"
        + "  \"type\": \""+ type+ "\",\n"
        + "  \"mediumContent\": \"" + mediumContent + "\"\n"
        + "}";
}
	public static void main(String[] args) {
//		System.out.println(generateTransactionValuePUTJson(1,2));
		System.out.println(generateReferenceLastOpenMessageJson(1,2,3,4,5,6));
//		System.out.println(generateSubjectConversationsJson(1));
//		System.out.println(generateMetadataValueJson(1));
//		System.out.println(generateMessageFolderJson(3,5,4));

//		System.out.println(generateUserConversationJson(22, 13, 7));
//		System.out.println(generateCustomTemplateJson(1));
	}
}
