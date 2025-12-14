public with sharing class SubscribersData {
    @AuraEnabled public List<Subscriber__c> records;
    @AuraEnabled public Integer totalRecords;
    @AuraEnabled public Integer totalPages;
    @AuraEnabled public Integer pageSize;
        
    public SubscribersData(List<Subscriber__c> records, Integer totalRecords, Integer pageSize) {
        this.records = records;
        this.totalRecords = totalRecords;
        this.pageSize = pageSize;
        this.totalPages = (Integer) Math.ceil((Decimal) totalRecords / pageSize);
    }
    
}