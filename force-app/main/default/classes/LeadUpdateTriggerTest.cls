@IsTest
public with sharing class LeadUpdateTriggerTest {
    
    @testSetup
    static void setup() {
        
        List<Lead> testLeads = TestFactory.getLead('Test ', 'Test Company', 3, true);
        
        for(Lead lead : testLeads){
            TestFactory.getTask('Not Started', lead.Id, 3, true);
        }
    }
    
    @IsTest
    static void testLeadUpdateTriggerSingle() {
        
        List<Lead> testLeads = [SELECT Id FROM Lead LIMIT 1];
        testLeads[0].Status = 'Qualified';
        
        Test.startTest();
        
        update testLeads;
        
        Test.stopTest();
        
        List<Task> updatedTasks = [SELECT Status FROM Task WHERE WhoId = :testLeads[0].Id];
        
        for(Task task : updatedTasks) {
            Assert.areEqual('Completed', task.Status, 'Expected Completed status');
        }
    }
    
    @IsTest
    static void testLeadUpdateTriggerMultiple() {
        
        List<Lead> testLeads = [SELECT Id FROM Lead];
        
        for(Lead lead : testLeads){
            lead.Status = 'Qualified';
        }
        
        Test.startTest();
        
        update testLeads;
        
        Test.stopTest();
        
        List<Id> leadsIds = new List<Id>();
        
        for(Lead lead : testLeads){
            leadsIds.add(lead.Id);
        }
        
        List<Task> updatedTasks = [SELECT Status FROM Task WHERE WhoId IN :leadsIds];
        
        for(Task task : updatedTasks) {
            Assert.areEqual('Completed', task.Status, 'Expected Completed status');
        }
    }
}