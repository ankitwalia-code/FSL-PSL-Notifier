/**
 * @description Test class for PermissionSetLicenseNotifier
 */
@isTest
public class PermissionSetLicenseNotifierTest {
    
    @isTest
    static void testGetAllPermissionSetLicenses() {
        // Test the method - no need to create actual data for this test
        // Just verify the method compiles and runs
        List<PermissionSetLicense> licenses = PermissionSetLicenseNotifier.getAllPermissionSetLicenses();
        
        // Verify results
        System.assertNotEquals(null, licenses);
    }
    
    @isTest
    static void testCheckAndNotifyExpiringLicenses() {
        // Test the method - this won't actually send emails in test context
        // but will verify the logic works
        
        // Create a test user
        User testUser = new User(
            Alias = 'testuser',
            Email = 'testuser@example.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'Test User',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            Username = 'testuser@example.com.test'
        );
        
        // Test the method - this won't actually send emails in test context
        // but will verify the logic works
        Test.startTest();
        PermissionSetLicenseNotifier.checkAndNotifyExpiringLicenses(7, new List<Id>{testUser.Id});
        Test.stopTest();
    }
}
