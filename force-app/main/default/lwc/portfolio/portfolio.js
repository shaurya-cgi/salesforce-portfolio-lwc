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

    get location() {
        return this.account?.Location__c;
    }

    get skills() {
        const raw = this.account?.Skills__c;
        return raw
            ? raw
                  .split(';')
                  .map((skill) => skill.trim())
                  .filter((skill) => skill.length > 0)
            : [];
    }

    get hasSkills() {
        return this.skills.length > 0;
    }

    get education() {
        return this.parseEntries(this.account?.Education__c).map((entry, index) => ({
            key: `education-${index}`,
            institution: entry.header[0],
            degree: entry.header[1],
            location: entry.header[2],
            duration: entry.header[3],
            grade: entry.header[4],
            bullets: this.toBulletItems(entry.bullets, `education-${index}`)
        }));
    }

    get hasEducation() {
        return this.education.length > 0;
    }

    get experience() {
        return this.parseEntries(this.account?.Experience__c).map((entry, index) => ({
            key: `experience-${index}`,
            company: entry.header[0],
            title: entry.header[1],
            duration: entry.header[2],
            location: entry.header[3],
            bullets: this.toBulletItems(entry.bullets, `experience-${index}`)
        }));
    }

    get hasExperience() {
        return this.experience.length > 0;
    }

    get projects() {
        return this.parseEntries(this.account?.Projects__c).map((entry, index) => ({
            key: `project-${index}`,
            title: entry.header[0],
            technologies: entry.header[1],
            url: entry.header[2],
            status: entry.header[3],
            bullets: this.toBulletItems(entry.bullets, `project-${index}`)
        }));
    }

    get hasProjects() {
        return this.projects.length > 0;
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

    get emailLink() {
        return this.email ? `mailto:${this.email}` : undefined;
    }

    get phoneLink() {
        return this.phone ? `tel:${this.phone}` : undefined;
    }

    /**
     * Converts a list of bullet strings into objects with stable keys, since
     * LWC does not allow using the for:each index as a template key.
     */
    toBulletItems(bullets, prefix) {
        return bullets.map((text, index) => ({ key: `${prefix}-bullet-${index}`, text }));
    }

    /**
     * Parses a long-text field made up of one or more entries separated by
     * a line containing only "@@@". Within each entry, the first line is a
     * pipe-separated header and any following lines starting with "- " are
     * treated as bullet points.
     */
    parseEntries(raw) {
        if (!raw) {
            return [];
        }
        return raw
            .split(/\r?\n@@@\r?\n?/)
            .map((block) => block.trim())
            .filter((block) => block.length > 0)
            .map((block) => {
                const lines = block.split(/\r?\n/).map((line) => line.trim());
                const [headerLine, ...rest] = lines;
                return {
                    header: headerLine.split('|').map((part) => part.trim()),
                    bullets: rest
                        .filter((line) => line.startsWith('-'))
                        .map((line) => line.replace(/^-+\s*/, ''))
                };
            });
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
