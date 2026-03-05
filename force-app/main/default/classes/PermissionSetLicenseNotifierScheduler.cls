/**
 * @description Scheduled Apex class to automatically check for expiring permission set licenses
 * @author Salesforce Developer
 */
global class PermissionSetLicenseNotifierScheduler implements Schedulable {
    
    /**
     * @description Main scheduled method that executes the license expiration check
     * @param sc The SchedulableContext object
     */
    global void execute(SchedulableContext sc) {
        try {
            // For demonstration purposes, we'll use a default threshold of 7 days
            // In a real implementation, this could be configurable via Custom Metadata or Custom Settings
            Integer daysThreshold = 7;
            
            // Get system admins (you can customize this query based on your org's structure)
            List<User> systemAdmins = [
                SELECT Id, Email, FirstName, LastName 
                FROM User 
                WHERE Profile.Name = 'System Administrator' 
                AND Email != null
                LIMIT 100
            ];
            
            List<Id> recipientIds = new List<Id>();
            for (User admin : systemAdmins) {
                recipientIds.add(admin.Id);
            }
            
            // Check and notify for expiring licenses
            PermissionSetLicenseNotifier.checkAndNotifyExpiringLicenses(daysThreshold, recipientIds);
            
        } catch (Exception e) {
            System.debug('Error in PermissionSetLicenseNotifierScheduler.execute: ' + e.getMessage());
            throw e;
        }
    }
}
