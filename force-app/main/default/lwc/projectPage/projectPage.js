import { LightningElement, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import getProjectById from '@salesforce/apex/ProjectController.getProjectById';

export default class ProjectPage extends LightningElement {

    recordId;
    project;
    error;

    // Get recordId from URL
    @wire(CurrentPageReference)
    getStateParameters(currentPageReference) {
        if (currentPageReference) {
            this.recordId = currentPageReference.state.recordId;
            console.log('Record Id:', this.recordId);
        }
    }

    // Fetch project details
    @wire(getProjectById, { recordId: '$recordId' })
    wiredProject({ data, error }) {
        if (data) {
            this.project = data;
            this.error = undefined;
            console.log('Project:', data);
        } else if (error) {
            this.error = error;
            this.project = undefined;
            console.error('Error:', error);
        }
    }
}