// Inserts (or updates) the Account record that powers the c-portfolio LWC.
// Run with: SFDX: Execute Anonymous Apex with Editor Contents

Account portfolioAccount;

List<Account> existing = [
    SELECT Id
    FROM Account
    WHERE Is_Portfolio_Owner__c = true
    LIMIT 1
];

portfolioAccount = existing.isEmpty() ? new Account() : existing[0];

portfolioAccount.Name = 'Shaurya Dhingra';
portfolioAccount.Portfolio_Title__c = 'Devops & Cloud Engineer';
portfolioAccount.Bio__c = 'I am Shaurya Dhingra';
portfolioAccount.Email__c = 'shaurya.dhingra@cginfinity.com';
portfolioAccount.Phone = '9922992299';
portfolioAccount.LinkedIn_URL__c = 'https://linkedin.com/in/shauryadhingra';
portfolioAccount.GitHub_URL__c = 'https://github.com/shaurya-cgi';
portfolioAccount.Skills__c = 'AWS, DevOps, Linux, Terraform, Python, C++, SQL, APIs';
portfolioAccount.Is_Portfolio_Owner__c = true;

upsert portfolioAccount;

System.debug('Portfolio account id: ' + portfolioAccount.Id);
