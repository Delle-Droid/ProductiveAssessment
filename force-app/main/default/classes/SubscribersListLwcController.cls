public with sharing class SubscribersListLwcController {
    
    @AuraEnabled(cacheable=true)
    public static SubscribersData getSubscribers(String searchTerm, Boolean includeDisconnected, Integer pageSize, Integer pageNumber) {
        String searchFilter = '%' + String.escapeSingleQuotes(searchTerm != null ? searchTerm : '') + '%';
        
        List<String> statuses = new List<String>{ 'ACTIVE', 'SUSPENDED' };
        if (includeDisconnected) {
            statuses.add('DISCONNECTED');
        }
        
        Integer offset = (pageNumber - 1) * pageSize;
        
        Integer totalRecords = [SELECT COUNT() FROM Subscriber__c
                                 WHERE (Name LIKE :searchFilter OR Phone__c LIKE :searchFilter)
                                 AND Status__c IN :statuses WITH SECURITY_ENFORCED];
        
        List<Subscriber__c> subscribers = [SELECT Id, Name, Phone__c, Email__c, Data_Used__c, Country__c, Date_Joined__c, Status__c FROM Subscriber__c
                                            WHERE (Name LIKE :searchFilter OR Phone__c LIKE :searchFilter)
                                            AND Status__c IN :statuses WITH SECURITY_ENFORCED ORDER BY Name ASC LIMIT :pageSize
                                            OFFSET :offset ];
        
        return new SubscribersData(subscribers, totalRecords, pageSize);
    }
}