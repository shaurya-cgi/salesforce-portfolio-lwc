# Personal Portfolio — Lightning Web Component

A Salesforce Lightning Web Component (LWC) that renders a personal portfolio — About, Experience, Projects, Education, Skills, and Contact — directly on the Home Page. All data is pulled live from a single **Account** record via an Apex controller; nothing is hardcoded in the component.

![Portfolio LWC on the Home Page](docs/images/portfolio-home.png)

## How It Works

```mermaid
graph LR
A["Account record<br/>(Is_Portfolio_Owner__c = true)"] -->|SOQL query| B["PortfolioController.getPortfolioAccount()<br/>(Apex, WITH USER_MODE)"]
B -->|"@wire returns data"| C["portfolio.js"]
C --> D["portfolio.html<br/>(rendered on Home Page)"]
```

1. **Data model** — Custom fields on the standard `Account` object hold the portfolio content (see [force-app/main/default/objects/Account/fields](force-app/main/default/objects/Account/fields)):
   - `Portfolio_Title__c`, `Location__c`, `Bio__c`, `Skills__c`, `Photo_URL__c`
   - `Email__c`, `LinkedIn_URL__c`, `GitHub_URL__c`
   - `Education__c`, `Experience__c`, `Projects__c` — long text fields holding one or more entries. Entries are separated by a line containing only `@@@`; each entry's first line is a `|`-separated header, and subsequent lines starting with `- ` become bullet points.
   - `Is_Portfolio_Owner__c` — checkbox flagging which single Account is used as the portfolio's data source (the Home Page has no record context to key off of).
2. **Controller** — [PortfolioController.cls](force-app/main/default/classes/PortfolioController.cls) exposes a single `@AuraEnabled(cacheable=true)` method that queries the flagged Account `WITH USER_MODE` for FLS/object security.
3. **Component** — [portfolio](force-app/main/default/lwc/portfolio) wires up to the controller, parses the delimited long-text fields into structured lists, and renders everything with plain HTML/CSS (no flexipage metadata was hand-authored; the component is added to the Home Page through Lightning App Builder).
4. **Security** — [Portfolio_Access.permissionset-meta.xml](force-app/main/default/permissionsets/Portfolio_Access.permissionset-meta.xml) grants read/edit field-level security on the custom fields, and the [Account page layout](force-app/main/default/layouts/Account-Account%20Layout.layout-meta.xml) exposes them for editing directly on the record.

## Editing Your Data

Because the component always reads live data, you can update your portfolio in either of two ways:

- **Recommended**: Open the flagged Account record in Salesforce and edit the **Portfolio Information** / **Education, Experience & Projects** sections directly.
- **Bulk reset**: Edit [scripts/apex/insertPortfolioData.apex](scripts/apex/insertPortfolioData.apex) and re-run it with `sf apex run --file scripts/apex/insertPortfolioData.apex --target-org <alias>` to upsert the record from scratch.

## Project Structure

- **`force-app/main/default/lwc/portfolio/`** — the LWC bundle (`.html`, `.js`, `.css`, `.js-meta.xml`)
- **`force-app/main/default/classes/`** — `PortfolioController.cls` (+ test class)
- **`force-app/main/default/objects/Account/fields/`** — custom fields backing the portfolio
- **`force-app/main/default/permissionsets/`** — `Portfolio_Access` permission set
- **`force-app/main/default/layouts/`** — updated Account page layout
- **`scripts/apex/insertPortfolioData.apex`** — one-time/anonymous Apex script to seed the Account record

## Deploying

```powershell
sf project deploy start --source-dir force-app --target-org <your-org-alias>
sf org assign permset --name Portfolio_Access --target-org <your-org-alias>
sf apex run --file scripts/apex/insertPortfolioData.apex --target-org <your-org-alias>
```

Then, in Setup → Home → Edit Page, drag the **Portfolio** component onto the Home Page and activate it.

## Common Salesforce CLI Commands

- `sf org login web`: Authorize an org
- `sf org open`: Open your org in a browser
- `sf org create scratch`: Create a scratch org
- `sf project deploy start`: Deploy metadata to your org
- `sf project retrieve start`: Retrieve metadata from your org
- `sf apex <command>`: Run Apex tests, run anonymous Apex blocks, and view logs

