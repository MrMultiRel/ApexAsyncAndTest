@isTest
public with sharing class ContactCaseRatingTest {
    
    @testSetup
    static void setup() {
        
        List<Contact> testContacts = TestFactory.getContact('Testerson', 'Test ', 3, true);
        
        TestFactory.getCase('Good rating case', testContacts[0].Id, 1, true);
        TestFactory.getCase('Medium rating case', testContacts[1].Id, 4, true);
        TestFactory.getCase('High risk rating case', testContacts[2].Id, 7, true);
    }
    
    @IsTest
    static void testContactCaseRating() {
        
        List<Contact> testContacts = [SELECT Id FROM Contact];
        ContactCaseRating caseRating = new ContactCaseRating(testContacts);
        
        Test.startTest();
        
        System.enqueueJob(caseRating);
        
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, Rating__c FROM Contact];

        Assert.areEqual('Good', updatedContacts[0].Rating__c, 'Expected Good rating');
        Assert.areEqual('Medium', updatedContacts[1].Rating__c, 'Expected Medium rating');
        Assert.areEqual('High Risk', updatedContacts[2].Rating__c, 'Expected High Risk rating');
    }
    
}