import { LightningElement, api } from 'lwc';

export default class VfPageLauncher extends LightningElement {
    @api pageName = 'PermissionSetLicenseNotifier';
    @api pageTitle = 'Permission Set License Notifier';
    
    handleClick() {
        // Launch the Visualforce page in a new tab/window
        window.open('/apex/' + this.pageName, '_blank');
    }
}
