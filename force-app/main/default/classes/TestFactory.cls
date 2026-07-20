@isTest
public class TestFactory {
    
    public static Account getAccount(String name, Boolean doInsert) {
        Account a = new Account(name = name);
        if(doInsert) {
            insert a;
        }
        return a;
    }
    
    public static Contact getContact(Id accountId, String fname, String lname, Boolean doInsert) {
        Contact c = new Contact(firstName = fname, lastName = lname, accountId = accountId);

        if(doInsert) {
            insert c;
        }

        return c;
    }

    public static List<Contact> getContact(String fistName, String lastName, Integer numberToCreate, Boolean doInsert) {

        List<Contact> contacts = new List<Contact>();
        
        for(Integer i = 0; i < numberToCreate; i++){
            contacts.add(new Contact(firstName = fistName + i, lastName = lastName));
        }

        if(doInsert) {
            insert contacts;
        }

        return contacts;
    }
    
    public static void generateAccountWithContacts(Integer numContacts) {
        
        Account a = getAccount('default account ltd', true);
        List<Contact> contacts = new List<Contact>();
        
        for(Integer i = 0; i < numContacts; i++) {
            String contactName = 'contact' + i;
            contacts.add(getContact(a.id, contactName, contactName, false));
        }
        
        insert contacts;
    }
    
    public static Opportunity[] generateOppsForAccount(
        id accountId,
        Decimal amount,
        Integer numOpps
    ) {
        List<Opportunity> opps = new List<Opportunity>();
        
        for(Integer i = 0; i < numOpps; i++) {
            Opportunity o = new Opportunity();
            o.name = 'Account ' + i;
            o.accountId = accountid;
            o.amount = amount;
            o.closeDate = Date.today().addDays(5);
            o.stageName = 'Prospecting';
            opps.add(o);
        }
        return opps;
    }
    
    public static User generateUser(String profileName) {
        UserRole userRole = new UserRole(
            DeveloperName = 'TestingTeam',
            Name = 'Testing Team'
        );
        
        insert userRole;
        
        User u = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = :profileName].Id,
            LastName = 'last',
            Email = 'Cpt.Awesome@awesomesauce.com',
            Username = 'Cpt.Awesome.' + DateTime.now().getTime() + '@awesomesauce.com',
            CompanyName = 'Testing Co',
            Title = 'Captian',
            Alias = 'alias',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            UserRoleId = userRole.Id
        );
        
        insert u;
        
        return u;
    }
    
    public static List<Lead> getLead(String lastName, String company, Integer numberToCreate, Boolean doInsert) {
        
        List<Lead> leads = new List<Lead>();
        
        for(Integer i = 0; i < numberToCreate; i++){
            leads.add(new Lead(LastName = lastName + i, Company = company));
        }
        
        if(doInsert) {
            insert leads;
        }

        return leads;
    }

    public static List<Task> getTask(String status, Id whoId, Integer numberToCreate, Boolean doInsert) {
        
        List<Task> tasks = new List<Task>();
            
        for(Integer i = 0; i < numberToCreate; i++) {
            tasks.add(new Task(Status = status, WhoId = whoId));
        }
            
        if(doInsert) {
            insert tasks;
        }

        return tasks;
    }

    public static List<Case> getCase(String subject, Id contactId, Integer numberToCreate, Boolean doInsert) {
        
        List<Case> cases = new List<Case>();

        for(Integer i = 0; i < numberToCreate; i++) {
            cases.add(new Case(Subject = subject, ContactId = contactId));
        }

        if(doInsert) {
            insert cases;
        }

        return cases;
    }

    public static List<Case> getCase(String status, Boolean archived, Id ownerId, Integer numberToCreate, Boolean doInsert) {
        
        List<Case> cases = new List<Case>();

        for(Integer i = 0; i < numberToCreate; i++) {
            cases.add(new Case(Status = status, Archived__c = archived, OwnerId = ownerId));
        }

        if(doInsert) {
            insert cases;
        }

        return cases;
    }

    public static List<Group> getQueue(String name, Integer numberToCreate, Boolean doInsert) {
        
        List<Group> queues = new List<Group>();

        for(Integer i = 0; i < numberToCreate; i++) {
            queues.add(new Group(Name = name, Type = 'Queue'));
        }

        if(doInsert) {
            insert queues;
        }

        return queues;
    }

    public static List<QueueSObject> getQueueSObject(String sObjectType, Id queueId, Integer numberToCreate, Boolean doInsert) {
        
        List<QueueSObject> sObjects = new List<QueueSObject>();

        for(Integer i = 0; i < numberToCreate; i++) {
            sObjects.add(new QueueSObject(SobjectType = sObjectType, QueueId = queueId));
        }

        if(doInsert) {
            insert sObjects;
        }

        return sObjects;
    }
}