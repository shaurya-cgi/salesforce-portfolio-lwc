@IsTest
private class PortfolioControllerTest {
    @TestSetup
    static void makeData() {
        insert new Account(
            Name = 'Test Portfolio Owner',
            Portfolio_Title__c = 'Aspiring Developer',
            Bio__c = 'Sample bio for testing.',
            Email__c = 'test@example.com',
            LinkedIn_URL__c = 'https://www.linkedin.com/in/example',
            GitHub_URL__c = 'https://github.com/example',
            Skills__c = 'Apex, LWC, SOQL',
            Photo_URL__c = 'https://example.com/photo.png',
            Is_Portfolio_Owner__c = true
        );

        insert new Account(Name = 'Unrelated Account');
    }

    @IsTest
    static void testGetPortfolioAccountReturnsOwner() {
        Test.startTest();
        Account result = PortfolioController.getPortfolioAccount();
        Test.stopTest();

        System.assertNotEquals(null, result, 'Expected a portfolio account to be returned.');
        System.assertEquals('Test Portfolio Owner', result.Name);
        System.assertEquals(true, result.Is_Portfolio_Owner__c);
    }

    @IsTest
    static void testGetPortfolioAccountReturnsNullWhenNoneFlagged() {
        delete [SELECT Id FROM Account WHERE Is_Portfolio_Owner__c = true];

        Test.startTest();
        Account result = PortfolioController.getPortfolioAccount();
        Test.stopTest();

        System.assertEquals(null, result, 'Expected no portfolio account to be returned.');
    }
}
