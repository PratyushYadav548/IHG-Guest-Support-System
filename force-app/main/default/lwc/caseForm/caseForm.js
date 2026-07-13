import { LightningElement, track } from 'lwc';
import createCase from '@salesforce/apex/CaseController.createCase';

export default class CaseForm extends LightningElement {

    @track subject = '';
    @track description = '';
    @track email = '';

    // Handle Subject
    handleSubject(event) {
        this.subject = event.target.value;
    }

    // Handle Description
    handleDescription(event) {
        this.description = event.target.value;
    }

    // Handle Email
    handleEmail(event) {
        this.email = event.target.value;
    }

    // Submit Case
    handleSubmit() {

        if (!this.email) {
            alert('Please enter email');
            return;
        }

        createCase({
            subject: this.subject,
            description: this.description,
            email: this.email
        })
        .then(result => {
            if (result === 'SUCCESS') {
                alert('Case Created Successfully');

                // Reset Form
                this.subject = '';
                this.description = '';
                this.email = '';
            } else {
                alert('Error: ' + result);
            }
        })
        .catch(error => {
            console.error(error);
            alert('Something went wrong');
        });
    }
}