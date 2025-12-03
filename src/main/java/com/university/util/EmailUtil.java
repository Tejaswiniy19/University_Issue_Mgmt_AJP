package com.university.util;

public class EmailUtil {
    
    // Simple email utility - can be expanded with JavaMail API
    public static boolean sendEmail(String to, String subject, String body) {
        // Placeholder for email functionality
        // To implement: Add javax.mail dependency and SMTP configuration
        System.out.println("Email to: " + to);
        System.out.println("Subject: " + subject);
        System.out.println("Body: " + body);
        return true;
    }
    
    public static void sendIssueCreatedNotification(String email, int issueId, String title) {
        String subject = "Issue Created: #" + issueId;
        String body = "Your issue '" + title + "' has been created successfully. " +
                     "You can track its status in your dashboard.";
        sendEmail(email, subject, body);
    }
    
    public static void sendIssueAssignedNotification(String email, int issueId, String title) {
        String subject = "Issue Assigned: #" + issueId;
        String body = "Issue '" + title + "' has been assigned to you. " +
                     "Please review and take appropriate action.";
        sendEmail(email, subject, body);
    }
    
    public static void sendIssueResolvedNotification(String email, int issueId, String title) {
        String subject = "Issue Resolved: #" + issueId;
        String body = "Your issue '" + title + "' has been resolved. " +
                     "Please check the resolution details.";
        sendEmail(email, subject, body);
    }
}
