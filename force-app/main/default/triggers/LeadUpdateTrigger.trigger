trigger LeadUpdateTrigger on Lead (after update) {
    
    List<Id> updatedIds = new List<Id>();
    
    for(Lead newLead : Trigger.new){
        
        if(newLead.Status == 'Qualified'){
            updatedIds.add(newLead.Id);
        }
        
    }

    LeadStatusFuture.CloseAllTasks(updatedIds);
    
}