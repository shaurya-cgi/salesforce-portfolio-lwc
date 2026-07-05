import { createElement } from '@lwc/engine-dom';
import Portfolio from 'c/portfolio';
import getPortfolioAccount from '@salesforce/apex/PortfolioController.getPortfolioAccount';

const MOCK_ACCOUNT = {
    Id: '001000000000001AAA',
    Name: 'Jane Doe',
    Portfolio_Title__c: 'Salesforce Developer',
    Bio__c: 'Passionate about building on the Salesforce platform.',
    Email__c: 'jane@example.com',
    Phone: '555-1234',
    LinkedIn_URL__c: 'https://www.linkedin.com/in/janedoe',
    GitHub_URL__c: 'https://github.com/janedoe',
    Skills__c: 'Apex, LWC, SOQL',
    Photo_URL__c: 'https://example.com/jane.png'
};

describe('c-portfolio', () => {
    afterEach(() => {
        // The jsdom instance is shared across test cases in a single file so reset the DOM
        while (document.body.firstChild) {
            document.body.removeChild(document.body.firstChild);
        }
        jest.clearAllMocks();
    });

    it('renders portfolio data returned by the wire adapter', async () => {
        // Arrange
        const element = createElement('c-portfolio', {
            is: Portfolio
        });

        // Act
        document.body.appendChild(element);
        getPortfolioAccount.emit(MOCK_ACCOUNT);
        await Promise.resolve();

        // Assert
        const name = element.shadowRoot.querySelector('.portfolio-name');
        expect(name.textContent).toBe(MOCK_ACCOUNT.Name);
    });

    it('shows an error message when the wire adapter errors', async () => {
        // Arrange
        const element = createElement('c-portfolio', {
            is: Portfolio
        });

        // Act
        document.body.appendChild(element);
        getPortfolioAccount.error({ body: { message: 'Query failed' } });
        await Promise.resolve();

        // Assert
        const error = element.shadowRoot.querySelector('.portfolio-error');
        expect(error).not.toBeNull();
        expect(error.textContent).toContain('Query failed');
    });
});
