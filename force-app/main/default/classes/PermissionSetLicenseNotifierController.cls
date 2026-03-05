public with sharing class PermissionSetLicenseNotifierController {
    
    // Properties
    public Integer daysThreshold { get; set; }
    public List<Id> selectedRecipientIds { get; set; }
    public List<PermissionSetLicenseWrapper> permissionSetLicenses { get; set; }
    public String notificationResult { get; set; }
    public Boolean success { get; set; }
    
    // Constructor
    public PermissionSetLicenseNotifierController() {
        daysThreshold = 7;
        selectedRecipientIds = new List<Id>();
        permissionSetLicenses = new List<PermissionSetLicenseWrapper>();
        notificationResult = null;
        success = false;
        
        // Initialize permission set licenses
        initializePermissionSetLicenses();
    }
    
    // Wrapper class for PermissionSetLicense to add checked property
    public class PermissionSetLicenseWrapper {
        public PermissionSetLicense license { get; set; }
        public Boolean checked { get; set; }
        public Id licenseId { get; set; }
        
        public PermissionSetLicenseWrapper(PermissionSetLicense license) {
            this.license = license;
            this.checked = false;
            this.licenseId = license.Id;
        }
    }
    
    // Initialize permission set licenses
    private void initializePermissionSetLicenses() {
        List<PermissionSetLicense> licenses = [
            SELECT Id, DeveloperName, ExpirationDate
            FROM PermissionSetLicense
            WHERE ExpirationDate != null
            ORDER BY ExpirationDate ASC
        ];
        
        for (PermissionSetLicense license : licenses) {
            permissionSetLicenses.add(new PermissionSetLicenseWrapper(license));
        }
    }
    
    // Get recipient options for the select list
    public List<SelectOption> getRecipientOptions() {
        List<SelectOption> options = new List<SelectOption>();
        
        // Get system administrators
        List<User> admins = [
            SELECT Id, Name, Email
            FROM User
            WHERE Profile.Name = 'System Administrator'
            AND Email != null
            ORDER BY Name
        ];
        
        for (User admin : admins) {
            options.add(new SelectOption(admin.Id, admin.Name));
        }
        
        return options;
    }
    
    // Send notification method
    public PageReference sendNotification() {
        try {
            // Validate selections
            if (selectedRecipientIds == null || selectedRecipientIds.isEmpty()) {
                notificationResult = 'Please select at least one recipient';
                success = false;
                return null;
            }
            
            // Get selected licenses by iterating through the wrappers
            List<PermissionSetLicense> selectedLicenses = new List<PermissionSetLicense>();
            for (PermissionSetLicenseWrapper wrapper : permissionSetLicenses) {
                if (wrapper.checked) {
                    selectedLicenses.add(wrapper.license);
                }
            }
            
            if (selectedLicenses.isEmpty()) {
                notificationResult = 'Please select at least one permission set license to monitor';
                success = false;
                return null;
            }
            
            // Call the existing Apex class to send notifications
            PermissionSetLicenseNotifier.checkAndNotifyExpiringLicenses(daysThreshold, selectedRecipientIds);
            
            notificationResult = 'Notification sent successfully!';
            success = true;
        } catch (Exception e) {
            notificationResult = 'Error sending notification: ' + e.getMessage();
            success = false;
        }
        
        return null;
    }
    
    // Schedule daily check method
    public PageReference scheduleDailyCheck() {
        try {
            // This would typically schedule the job
            // For now, we'll just show a message
            notificationResult = 'Daily check scheduling functionality would be implemented here';
            success = true;
        } catch (Exception e) {
            notificationResult = 'Error scheduling daily check: ' + e.getMessage();
            success = false;
        }
        
        return null;
    }
}
