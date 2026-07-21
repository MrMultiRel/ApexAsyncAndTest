public with sharing class ContactCaseRating implements Queueable {
    
    private List<Id> contactIds = new List<Id>();
    
    public ContactCaseRating(List<Contact> contactsForRating){
        
        for (Contact contact : contactsForRating) {
            this.contactIds.add(contact.Id);
        }
    }
    
    public void execute(QueueableContext context) {
        
        Map<Id, Contact> contactsToUpdateMap = new Map<Id, Contact>();
        
        for (Id contactId : this.contactIds) {
            contactsToUpdateMap.put(contactId, new Contact(Id = contactId, Rating__c = 'Good'));
        }
        
        for(AggregateResult result : [
            SELECT ContactId, COUNT(Id) totalCases
            FROM Case
            WHERE ContactId IN :this.contactIds
            GROUP BY ContactId
        ]){
            
            String rating = '';
            Id contactId = (Id)result.get('ContactId');
            Integer caseCount = (Integer)result.get('totalCases');
            
            if (caseCount > 5) {
                rating = 'High Risk';
            }
            else if (caseCount < 2){
                rating = 'Good';
            }
            else{
                rating = 'Medium';
            }
            
            Contact addContact = new Contact(Id = (Id)result.get('ContactId'), Rating__c = rating);
            
            contactsToUpdateMap.put(contactId, addContact);
        }
        
        update contactsToUpdateMap.values();
    }
}