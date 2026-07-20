@IsTest
public with sharing class LeadStatusFutureTest {
    
    @testSetup
    static void setup() {
        
        List<Lead> testLeads = TestFactory.getLead('Test ', 'Test Company', 3, true);
        
        for(Lead lead : testLeads){
            TestFactory.getTask('Not Started', lead.Id, 3, true);
        }
    }
    
    @IsTest
    static void testCloseAllTasksSingle() {
        
        List<Lead> testLeads = [SELECT Id FROM Lead LIMIT 1];
        
        Test.startTest();
        
        LeadStatusFuture.CloseAllTasks(new List<Id>{testLeads[0].Id});
        
        Test.stopTest();
        
        List<Task> updatedTasks = [SELECT Status FROM Task WHERE WhoId = :testLeads[0].Id];
        
        for(Task task : updatedTasks) {
            Assert.areEqual('Completed', task.Status, 'Excpected Completed status');
        }
        
    }
    
    @IsTest
    static void testCloseAllTasksMultiple() {
        
        List<Lead> testLeads = [SELECT Id FROM Lead];
        
        List<Id> leadsIds = new List<Id>();
        
        for(Lead lead : testLeads){
            leadsIds.add(lead.Id);
        }
        
        Test.startTest();
        
        LeadStatusFuture.CloseAllTasks(leadsIds);
        
        Test.stopTest();
        
        List<Task> updatedTasks = [SELECT Status FROM Task WHERE WhoId IN :leadsIds];
        
        for(Task task : updatedTasks) {
            Assert.areEqual('Completed', task.Status, 'Excpected Completed status');
        }
        
    }
}