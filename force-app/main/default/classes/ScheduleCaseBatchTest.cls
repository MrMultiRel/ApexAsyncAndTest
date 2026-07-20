@isTest
public with sharing class ScheduleCaseBatchTest {
    
    @isTest
    static void testScheduleCaseBatch(){

        String cron = '0 0 0 * * ?';
        
        Test.startTest();
        
        String jobId = System.schedule('Test Case Archive Job', cron, new ScheduleCaseBatch());
        
        Test.stopTest();
        
        CronTrigger chroneTrigger = [SELECT Id, CronExpression, TimesTriggered FROM CronTrigger WHERE Id = :jobId];
        Assert.areEqual(cron, chroneTrigger.CronExpression, 'Excpected 0 0 0 * * ?');

        List<AsyncApexJob> batchJobs = [
            SELECT Id, JobType, ApexClass.Name 
            FROM AsyncApexJob 
            WHERE JobType = 'BatchApex' AND ApexClass.Name = 'ArchiveCaseBatch'
        ];
        Assert.areEqual(1, batchJobs.size(), 'Excpected 1');
    }
}
