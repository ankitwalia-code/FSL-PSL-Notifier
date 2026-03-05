# Permission Set License Notifier

This Salesforce project provides a solution to automatically notify system administrators about expiring permission set licenses.

## Features

- Automatically checks for permission set licenses that are about to expire
- Sends email notifications to configured system administrators
- Configurable expiration threshold (number of days)
- User-friendly interface for selecting licenses to monitor and recipients

## Components

### Apex Classes
1. **PermissionSetLicenseNotifier** - Main logic for checking expiring licenses and sending notifications
2. **PermissionSetLicenseNotifierScheduler** - Scheduled Apex class for automatic daily checks
3. **PermissionSetLicenseNotifierTest** - Test class for Apex functionality
4. **PermissionSetLicenseNotifierController** - Visualforce controller for the VF page implementation

### Lightning Web Component
- **permissionSetLicenseNotifier** - Admin interface for configuring notifications (LWC version)
- **vfPageLauncher** - Component to launch the Visualforce page (for App Manager access)

### Visualforce Page
- **PermissionSetLicenseNotifier** - Admin interface for configuring notifications (VF version)

### Email Template
- **Permission Set License Expiration** - Email template for notifications

## Setup Instructions

### For LWC Version:
1. Deploy the components to your Salesforce org
2. Schedule the `PermissionSetLicenseNotifierScheduler` class to run daily
3. Navigate to the Permission Set License Notifier component to configure settings
4. Select the permission sets to monitor and recipients to notify
5. Set the expiration threshold (in days)

### For Visualforce Version:
1. Deploy the components to your Salesforce org
2. Navigate to the PermissionSetLicenseNotifier Visualforce page
3. Select the permission sets to monitor and recipients to notify
4. Set the expiration threshold (in days)
5. Click "Send Notification Now" to send immediate notifications

## Configuration

The scheduler currently uses a default threshold of 7 days and looks for users with the "System Administrator" profile. These can be customized in the `PermissionSetLicenseNotifierScheduler` class.

## Usage

### LWC Version:
1. Go to the Permission Set License Notifier Lightning component
2. Select the permission set licenses you want to monitor
3. Choose the system administrators who should receive notifications
4. Set the expiration threshold (days)
5. Click "Send Notification Now" to send immediate notifications
6. The scheduled job will automatically check for expiring licenses daily

### Visualforce Version:
1. Go to the PermissionSetLicenseNotifier Visualforce page
2. Select the permission set licenses you want to monitor
3. Choose the system administrators who should receive notifications
4. Set the expiration threshold (days)
5. Click "Send Notification Now" to send immediate notifications

## Customization

To customize the recipient selection, modify the query in `PermissionSetLicenseNotifierScheduler.execute()` method.

To change the notification threshold, modify the default value in `PermissionSetLicenseNotifierScheduler.execute()` method.

To modify the email content, update the `generateEmailBody()` method in `PermissionSetLicenseNotifier` class.
