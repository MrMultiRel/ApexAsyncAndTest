public with sharing class LeadStatusFuture {

    @future
    public static void CloseAllTasks(List<Id> leadIds){

        List<Task> leadTasks = [SELECT Id, Status FROM Task WHERE WhoId IN :leadIds];

        for(Task task : leadTasks){
            task.Status = 'Completed';
        }

        update leadTasks;
    }
}