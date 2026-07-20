public with sharing class ScheduleCaseBatch implements Schedulable {
    
    public void execute(SchedulableContext sc) {
        ArchiveCaseBatch archive = new ArchiveCaseBatch();
        Database.executeBatch(archive);
    }
    
}