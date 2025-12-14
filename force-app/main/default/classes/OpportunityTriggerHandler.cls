public class OpportunityTriggerHandler {

    public static void updateTotalAmountOnAccount(List<Opportunity> newOpps, List<Opportunity> oldOpps) {
        Set<Id> accountIds = new Set<Id>();
        
        if (newOpps != null) {
            for (Opportunity opp : newOpps) {
                accountIds.add(opp.AccountId);
            }
        }
        
        if (oldOpps != null) {
            for (Opportunity opp : oldOpps) {
                accountIds.add(opp.AccountId);
            }
        }
        
        accountIds.remove(null);
        
        if (accountIds.isEmpty()) {
            return;
        }
        
        Map<Id, Account> accountMap = new Map<Id, Account>();
        for (Id accId : accountIds) {
            accountMap.put(accId, new Account(Id = accId, Total_Amount__c = 0));
        }
        
        for (AggregateResult ar : [SELECT AccountId, SUM(Amount) totalAmount FROM Opportunity WHERE AccountId IN :accountIds WITH SECURITY_ENFORCED GROUP BY AccountId]) {
            accountMap.get((Id) ar.get('AccountId')).Total_Amount__c = (Decimal) ar.get('totalAmount');
        }
        
        List<Account> accountsToUpdate = accountMap.values();
        
        update accountsToUpdate;
    }
    
}