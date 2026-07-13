import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class ProjectList extends NavigationMixin(LightningElement) {

    handleProjectClick() {
        console.log('Clicked Projects'); // debug

        this[NavigationMixin.Navigate]({
            type: 'comm__namedPage',
            attributes: {
                name: 'ProjectPage__c' // ✅ from your screenshot
            }
        });
    }
}