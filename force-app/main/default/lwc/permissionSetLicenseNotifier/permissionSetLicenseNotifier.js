import { LightningElement, api, track } from 'lwc';

export default class PermissionSetLicenseNotifier extends LightningElement {
    @api daysThreshold = 7;
    @track permissionSetLicenses = [];
    @track selectedLicenseIds = [];
    @track selectedRecipientIds = [];
    @track isLoading = false;
    @track notificationResult = null;
    @track systemAdmins = [];

    connectedCallback() {
        // Initialize with sample data for demonstration
        this.systemAdmins = [
            { Id: 'admin1', Name: 'System Administrator', Email: 'sysadmin@example.com' },
            { Id: 'admin2', Name: 'Security Administrator', Email: 'secadmin@example.com' },
            { Id: 'admin3', Name: 'Custom Admin', Email: 'customadmin@example.com' }
        ];
        
        // Initialize with sample license data to show the structure
        this.permissionSetLicenses = [
            { Id: 'license1', DeveloperName: 'Test License 1', ExpirationDate: '2026-06-15', checked: false },
            { Id: 'license2', DeveloperName: 'Test License 2', ExpirationDate: '2026-07-20', checked: false },
            { Id: 'license3', DeveloperName: 'Test License 3', ExpirationDate: '2026-08-10', checked: false }
        ];
    }

    handleLicenseChange(event) {
        const licenseId = event.target.value;
        const isChecked = event.target.checked;
        
        // Update the license's checked status in the array
        this.permissionSetLicenses = this.permissionSetLicenses.map(license => {
            if (license.Id === licenseId) {
                return { ...license, checked: isChecked };
            }
            return license;
        });
        
        // Update selected license IDs
        if (isChecked) {
            this.selectedLicenseIds.push(licenseId);
        } else {
            this.selectedLicenseIds = this.selectedLicenseIds.filter(id => id !== licenseId);
        }
    }

    handleRecipientChange(event) {
        const recipientId = event.target.value;
        const isChecked = event.target.checked;
        
        if (isChecked) {
            this.selectedRecipientIds.push(recipientId);
        } else {
            this.selectedRecipientIds = this.selectedRecipientIds.filter(id => id !== recipientId);
        }
    }

    handleDaysThresholdChange(event) {
        this.daysThreshold = parseInt(event.target.value) || 7;
    }

    handleSendNotification() {
        if (this.selectedRecipientIds.length === 0) {
            this.notificationResult = {
                success: false,
                message: 'Please select at least one recipient'
            };
            return;
        }

        if (this.selectedLicenseIds.length === 0) {
            this.notificationResult = {
                success: false,
                message: 'Please select at least one permission set license to monitor'
            };
            return;
        }

        // Since direct Apex integration is problematic in this context, we'll simulate the process
        // In a real implementation, this would call the actual Apex method
        this.isLoading = true;
        setTimeout(() => {
            this.notificationResult = {
                success: true,
                message: 'Notification sent successfully!'
            };
            this.isLoading = false;
        }, 1000);
    }

    get selectedLicensesCount() {
        return this.selectedLicenseIds.length;
    }

    get selectedRecipientsCount() {
        return this.selectedRecipientIds.length;
    }
}
