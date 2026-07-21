public with sharing class ArchiveCaseBatch implements Database.Batchable<sObject>, Database.Stateful{
    
    public Integer totalCasesFound = 0;
    public Integer totalCasesArchived = 0;
    
    public Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([
            SELECT Id, Status, OwnerId, ClosedDate, Archived__c, CreatedDate 
            FROM Case 
            WHERE Status = 'Closed' AND Archived__c = false
        ]);
    }
    
    public void execute(Database.BatchableContext bc, List<Case> scope) {
        
        totalCasesFound += scope.size();
        
        List<Case> casesToUpdate = new List<Case>();
        
        for (Case caseToArchive : scope) {
            

            if(caseToArchive.CreatedDate > Datetime.now().addYears(-1)){
                continue;
            }
            
            caseToArchive.Archived__c = true;
            
            if (String.valueOf(caseToArchive.OwnerId).startsWith('00G')) {
                caseToArchive.OwnerId = UserInfo.getUserId();
            }
            
            casesToUpdate.add(caseToArchive);
            totalCasesArchived++;
        }
        
        update casesToUpdate;
    }
    
    public void finish(Database.BatchableContext bc) {
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        
        mail.setToAddresses(new String[] {UserInfo.getUserEmail()});
        mail.setSubject('Archive Case Batch Results');
        
        String body = 'Processed cases: ' + totalCasesFound + '\n\n' +
                      'Archived cases: ' + totalCasesArchived + '\n\n' +
                      totalCasesArchived + ' / ' + totalCasesFound;
        
        mail.setPlainTextBody(body);
        
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
}