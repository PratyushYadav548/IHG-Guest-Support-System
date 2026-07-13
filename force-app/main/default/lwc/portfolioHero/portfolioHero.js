import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class PortfolioHero extends NavigationMixin(LightningElement) {

    imageUrl = 'https://cdn-icons-png.flaticon.com/512/2721/2721293.png'; // replace later

    navigateToProjects() {
        this[NavigationMixin.Navigate]({
            type: 'comm__namedPage',
            attributes: {
                name: 'Projects__c'
            }
        });
    }
}