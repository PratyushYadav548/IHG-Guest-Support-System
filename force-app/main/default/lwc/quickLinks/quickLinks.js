import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class QuickLinks extends NavigationMixin(LightningElement) {

    navigate(pageName) {
        this[NavigationMixin.Navigate]({
            type: 'comm__namedPage',
            attributes: {
                name: pageName
            }
        });
    }

    goToProjects() {
        this.navigate('ProjectPage'); // ⚠️ match your page name
    }

    goToSkills() {
        this.navigate('Skills');
    }

    goToCertifications() {
        this.navigate('Certifications');
    }
}