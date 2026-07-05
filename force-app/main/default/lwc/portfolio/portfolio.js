import { LightningElement, wire } from 'lwc';
import getPortfolioAccount from '@salesforce/apex/PortfolioController.getPortfolioAccount';

export default class Portfolio extends LightningElement {
    account;
    error;

    @wire(getPortfolioAccount)
    wiredAccount({ data, error }) {
        if (data) {
            this.account = data;
            this.error = undefined;
        } else if (error) {
            this.error = this.reduceError(error);
            this.account = undefined;
        }
    }

    get isLoaded() {
        return !!this.account && !this.error;
    }

    get hasError() {
        return !!this.error;
    }

    get name() {
        return this.account?.Name;
    }

    get title() {
        return this.account?.Portfolio_Title__c;
    }

    get bio() {
        return this.account?.Bio__c;
    }

    get email() {
        return this.account?.Email__c;
    }

    get phone() {
        return this.account?.Phone;
    }

    get skills() {
        const raw = this.account?.Skills__c;
        return raw
            ? raw
                  .split(',')
                  .map((skill) => skill.trim())
                  .filter((skill) => skill.length > 0)
            : [];
    }

    get hasSkills() {
        return this.skills.length > 0;
    }

    get linkedInUrl() {
        return this.account?.LinkedIn_URL__c;
    }

    get gitHubUrl() {
        return this.account?.GitHub_URL__c;
    }

    get photoUrl() {
        return this.account?.Photo_URL__c;
    }

    reduceError(error) {
        if (error?.body?.message) {
            return error.body.message;
        }
        if (error?.body?.pageErrors?.length) {
            return error.body.pageErrors.map((e) => e.message).join(', ');
        }
        return 'An unknown error occurred while loading the portfolio.';
    }
} 