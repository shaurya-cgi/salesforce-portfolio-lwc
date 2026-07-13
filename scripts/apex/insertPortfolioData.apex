// Inserts (or updates) the Account record that powers the c-portfolio LWC.
// Run with: SFDX: Execute Anonymous Apex with Editor Contents
//
// Education__c, Experience__c, and Projects__c each hold one or more entries
// separated by a line containing only "@@@". The first line of each entry is
// a pipe-separated header, and any following lines starting with "- " are
// rendered as bullet points by the portfolio.js parser.

Account portfolioAccount;

List<Account> existing = [
    SELECT Id
    FROM Account
    WHERE Is_Portfolio_Owner__c = true
    LIMIT 1
];

portfolioAccount = existing.isEmpty() ? new Account() : existing[0];

String education =
    'Dronacharya Group of Institutions (Affiliated to AKTU) | Bachelor of Technology, Computer Science and Engineering | Greater Noida, Uttar Pradesh | Expected June 2027 | CGPA: 7.0\n' +
    '- Relevant Coursework: Operating Systems, Computer Networks, DBMS, Data Structures & Algorithms\n' +
    '@@@\n' +
    'St. Francis De Sales School — CBSE | Class XII | New Delhi | 2023 | 84.4%\n' +
    '@@@\n' +
    'St. Francis De Sales School — CBSE | Class X | New Delhi | 2021 | 83.6%';

String experience =
    'CG Infinity | SDE Intern | 2026 - Present | Remote\n' +
    '- Contributing to backend feature development and cloud infrastructure automation as part of the engineering team\n' +
    '- Collaborating on scalable API design, code reviews, and deployment pipelines';

String projects =
    'DevDeploy — Self-Hosted Deployment Platform (In Progress) | Go, Gin, PostgreSQL, Docker, NGINX, AWS EC2, Terraform | https://github.com/shaurya-cgi | In Progress\n' +
    '- Building a self-hosted deployment platform (Heroku/Render-inspired) with Go/Gin REST APIs, PostgreSQL, Docker, and NGINX on AWS EC2\n' +
    '- Designed 10+ REST endpoints in Go/Gin (auth, deployments, status); managed PostgreSQL schema across 5+ migrations via golang-migrate\n' +
    '- Containerized 2 services with Docker; deployed on AWS EC2 with NGINX reverse proxy and Terraform-provisioned infrastructure\n' +
    '@@@\n' +
    'Linux Security Monitor | Go, FastAPI, React, AWS EC2 | https://github.com/shaurya-cgi | Completed\n' +
    '- Built a Go-based Linux monitoring agent collecting installed package inventory and 3 CIS-style security checks (SSH config, UFW, auditd) per host\n' +
    '- Developed a 5-endpoint FastAPI backend on AWS EC2 serving host inventory, package data, and CIS compliance results\n' +
    '- Built a 4-page React/TypeScript dashboard to visualize host inventory, installed packages, and security check results';

portfolioAccount.Name = 'Shaurya Dhingra';
portfolioAccount.Portfolio_Title__c = 'Computer Science Student | Backend & Cloud Developer';
portfolioAccount.Location__c = 'New Delhi, India';
portfolioAccount.Bio__c = 'Computer Science student graduating in 2027 with experience in backend development, distributed systems fundamentals, and cloud infrastructure using Go, Python, FastAPI, PostgreSQL, Docker, AWS, and Terraform. Interested in Software Engineering roles focused on backend systems, scalable APIs, and cloud-native applications.';
portfolioAccount.Email__c = 'shauryad.dev@gmail.com';
portfolioAccount.Phone = '+91-8010046707';
portfolioAccount.LinkedIn_URL__c = 'https://linkedin.com/in/shauryadhingra';
portfolioAccount.GitHub_URL__c = 'https://github.com/shaurya-cgi';
portfolioAccount.Skills__c = 'Python; Go; C++; FastAPI; REST APIs; PostgreSQL; SQLAlchemy; AWS (EC2, S3, IAM, VPC, Lambda, SQS); Terraform; Linux; Data Structures & Algorithms; Object-Oriented Programming; Git; AWS CLI; CloudWatch';
portfolioAccount.Education__c = education;
portfolioAccount.Experience__c = experience;
portfolioAccount.Projects__c = projects;
portfolioAccount.Is_Portfolio_Owner__c = true;

upsert portfolioAccount;

System.debug('Portfolio account id: ' + portfolioAccount.Id);
