package runners;

import org.junit.AfterClass;
import org.junit.runner.RunWith;

import io.cucumber.junit.Cucumber;
import io.cucumber.junit.CucumberOptions;
//import utils.EmailReportSender;
import utils.ReportUtils;

@RunWith(Cucumber.class)
@CucumberOptions(
    features = {
//    		"src/test/resources/features/01_tenant.feature",
//    		"src/test/resources/features/02_conversation.feature",
//    		"src/test/resources/features/version.feature",
//    		"src/test/resources/features/03_activitytype.feature",
//    		"src/test/resources/features/04_context.feature",
//    		"src/test/resources/features/05_flag.feature",
//    		"src/test/resources/features/06_foldertype.feature",
//    		"src/test/resources/features/07_groupuser.feature",
//    		"src/test/resources/features/08_scopeconfiguration.feature",
//    		"src/test/resources/features/09_transactionkey.feature",
//    		"src/test/resources/features/10_transactionvalue.feature",
//    		"src/test/resources/features/11_folder.feature",
//    		"src/test/resources/features/12_folderrole.feature",
//    		"src/test/resources/features/13_sender.feature",
//    		"src/test/resources/features/14_senderuser.feature",
//    		"src/test/resources/features/15_subjectconversation.feature",
//    		"src/test/resources/features/16_metadatakey.feature",
//    		"src/test/resources/features/17_metadatavalue.feature",
//    		"src/test/resources/features/18_metadatagroup.feature",
//    		"src/test/resources/features/19_activityvalue.feature",
//    		"src/test/resources/features/20_activityaction.feature",
//    		"src/test/resources/features/21_activityuser.feature",
    		"src/test/resources/features/22_message.feature",
//    		"src/test/resources/features/23_messagefolder.feature",
//    		"src/test/resources/features/24_messagelocking.feature",
//    		"src/test/resources/features/25_messaginggroup.feature",
//    		"src/test/resources/features/26_metadatamessagedata.feature",
//    		"src/test/resources/features/27_recentfolder.feature",
//    		"src/test/resources/features/28_recipient.feature",
//    		"src/test/resources/features/29_referencelastopenmessage.feature",
//    		"src/test/resources/features/30_relevantmetadata.feature",
//    		"src/test/resources/features/31_transactionmessagedata.feature",
//    		"src/test/resources/features/32_userconversation.feature",
//    		"src/test/resources/features/33_userfolder.feature",
//    		"src/test/resources/features/34_whoreplied.feature",
//    		"src/test/resources/features/35_attachment.feature",
//    		"src/test/resources/features/36_customtemplate.feature",
//    		"src/test/resources/features/End_to_end.feature",
    		},
    glue = {"Messaging_persistence"},
    plugin = {"pretty", "reports.ExtentCucumberListener"},
    monochrome = true
)
public class EndtoEndRunner {
//	@AfterClass
//	public static void tearDown() {
//	    try {
//	        // You can change extension to .html or .pdf depending on your report
//	        String latest = ReportUtils.getLatestReportFile("target", ".html");
//	        System.out.println("Latest report file: " + latest);
//
//	        if (latest != null) {
//	            // change recipient(s) as needed (comma-separated accepted by InternetAddress.parse)
//	            EmailReportSender.sendReport("chetan.patil@dharbor.com", latest);
//	        } else {
//	            System.out.println("No report file found in target/ to send.");
//	        }
//	    } catch (Exception e) {
//	        e.printStackTrace();
//	    }
//	}
	
//	@AfterClass
//	public static void tearDown() {
//	    try {
//	        // Optional: ask your Extent listener to flush if available so HTML is finalized
//	        try {
//	            // if you implemented a flush method on your listener/manager, call it:
//	            // reports.ExtentCucumberListener.flushReports();
//	        } catch (Throwable ignored) {}
//
//	        // Print the resolved latest file (debug)
//	        String latest = ReportUtils.getLatestReportFile("target", ".html");
//	        System.out.println("Latest report file : " + latest);
//
//	        // Read version stored earlier by VersionSteps
//	        String version = System.getProperty("detected.version", "").trim();
//
//	        // Call EmailReportSender which will find the latest HTML and include version in subject/body
//	        EmailReportSender.sendReport("chetan.patil@dharbor.com", version);
//
//	        System.out.println("Email triggered with version=" + version);
//
//	    } catch (Exception e) {
//	        e.printStackTrace();
//	    }
//	}
//	
}