@isTest
public with sharing class ArchiveCaseBatchTest {
    
    @TestSetup
    static void setup(){
        
        User thisUser = [SELECT Id FROM User WHERE Id = :UserInfo.getUserId()];
        
        Group testQueue;
        
        System.runAs(thisUser) {
            testQueue = TestFactory.getQueue('Test Queue', 1, true)[0];
            TestFactory.getQueueSObject('Case', testQueue.Id, 1, true);
        }
        
        Case oldCaseUser = TestFactory.getCase('Closed', false, UserInfo.getUserId(), 1, true)[0];
        Case oldCaseQueue = TestFactory.getCase('Closed', false, testQueue.Id, 1, true)[0];
        Case newCase = TestFactory.getCase('Closed', false, UserInfo.getUserId(), 1, true)[0];        

        Test.setCreatedDate(oldCaseUser.Id, Datetime.now().addYears(-1).addDays(-5));
        Test.setCreatedDate(oldCaseQueue.Id, Datetime.now().addYears(-1).addDays(-5));
    }
    
    @isTest
    static void TestArchiveCaseBatch(){
        
        Test.startTest();
        
        ArchiveCaseBatch batch = new ArchiveCaseBatch();
        Database.executeBatch(batch);
        
        Test.stopTest();

        List<Case> archivedCases = new List<Case>([SELECT Id, Archived__c FROM Case Where Archived__c = True]);
        List<Case> queueCases = new List<Case>([SELECT Id, OwnerId FROM Case Where OwnerId != :UserInfo.getUserId()]);
        
        Assert.areEqual(2, archivedCases.size(), 'Excpected 2');
        Assert.areEqual(0, queueCases.size(), 'Excpected 0');
    }
}