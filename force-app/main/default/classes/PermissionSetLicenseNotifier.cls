/**
 * @description Class to handle permission set license expiration notifications
 * @author Salesforce Developer
 */
public with sharing class PermissionSetLicenseNotifier {
    
    /**
     * @description Main method to check for expiring permission set licenses and send notifications
     * @param daysThreshold Number of days before expiration to trigger notification
     * @param recipientIds List of user IDs to notify
     */
    public static void checkAndNotifyExpiringLicenses(Integer daysThreshold, List<Id> recipientIds) {
        try {
            // Get permission set licenses that are expiring within the specified threshold
            Date today = Date.today();
            Date thresholdDate = today.addDays(daysThreshold);
            
            List<PermissionSetLicense> expiringLicenses = [
                SELECT Id, DeveloperName, ExpirationDate
                FROM PermissionSetLicense
                WHERE ExpirationDate != null 
                AND ExpirationDate <= :thresholdDate
                AND ExpirationDate >= :today
                ORDER BY ExpirationDate ASC
            ];
            
            if (!expiringLicenses.isEmpty()) {
                // Send notifications to recipients
                sendNotifications(expiringLicenses, recipientIds, daysThreshold);
            }
        } catch (Exception e) {
            System.debug('Error in checkAndNotifyExpiringLicenses: ' + e.getMessage());
            throw e;
        }
    }
    
    /**
     * @description Send email notifications for expiring licenses
     * @param expiringLicenses List of expiring permission set licenses
     * @param recipientIds List of user IDs to notify
     * @param daysThreshold Number of days before expiration
     */
    private static void sendNotifications(List<PermissionSetLicense> expiringLicenses, List<Id> recipientIds, Integer daysThreshold) {
        try {
            // Create email template
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            
            // Set recipients
            List<String> toAddresses = new List<String>();
            for (Id userId : recipientIds) {
                User recipient = [SELECT Email, FirstName, LastName FROM User WHERE Id = :userId LIMIT 1];
                if (recipient != null && recipient.Email != null) {
                    toAddresses.add(recipient.Email);
                }
            }
            
            if (toAddresses.isEmpty()) {
                System.debug('No valid recipients found for notification');
                return;
            }
            
            email.setToAddresses(toAddresses);
            email.setSubject('Permission Set License Expiration Alert');
            
            // Generate email body
            String emailBody = generateEmailBody(expiringLicenses, daysThreshold);
            email.setPlainTextBody(emailBody);
            
            // Send email
            Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{email});
            
            System.debug('Successfully sent ' + expiringLicenses.size() + ' notifications for expiring licenses');
            
        } catch (Exception e) {
            System.debug('Error sending notifications: ' + e.getMessage());
            throw e;
        }
    }
    
    /**
     * @description Generate email body with expiring license details
     * @param expiringLicenses List of expiring permission set licenses
     * @param daysThreshold Number of days before expiration
     * @return Formatted email body
     */
    private static String generateEmailBody(List<PermissionSetLicense> expiringLicenses, Integer daysThreshold) {
        String body = 'Dear Admin,\n\n';
        body += 'The following permission set licenses are expiring within ' + daysThreshold + ' days:\n\n';
        
        for (PermissionSetLicense license : expiringLicenses) {
            body += 'License Name: ' + license.DeveloperName + '\n';
            body += 'Developer Name: ' + license.DeveloperName + '\n';
            body += 'Expiration Date: ' + license.ExpirationDate + '\n';
            body += '------------------------\n';
        }
        
        body += '\nPlease take appropriate action to renew or manage these licenses.\n';
        body += 'This is an automated notification from the Salesforce system.';
        
        return body;
    }
    
    /**
     * @description Method to get all permission set licenses for configuration purposes
     * @return List of all permission set licenses
     */
    public static List<PermissionSetLicense> getAllPermissionSetLicenses() {
        return [
            SELECT Id, DeveloperName, ExpirationDate
            FROM PermissionSetLicense
            WHERE ExpirationDate != null
            ORDER BY ExpirationDate ASC
        ];
    }
}
