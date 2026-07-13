/**
 * Provides read-only access to the Account record that stores the
 * portfolio owner's data, for use by the c-portfolio LWC.
 */
public with sharing class PortfolioController {
    /**
     * Returns the single Account flagged as the portfolio owner.
     * Uses WITH USER_MODE so the query enforces the running user's
     * object and field-level security automatically.
     */
    @AuraEnabled(cacheable=true)
    public static Account getPortfolioAccount() {
        List<Account> accounts = [
            SELECT Id, Name, Phone, Portfolio_Title__c, Bio__c, Email__c,
                   LinkedIn_URL__c, GitHub_URL__c, Skills__c, Photo_URL__c,
                   Location__c, Education__c, Experience__c, Projects__c
            FROM Account
            WHERE Is_Portfolio_Owner__c = true
            WITH USER_MODE
            LIMIT 1
        ];
        return accounts.isEmpty() ? null : accounts[0];
    }
}
