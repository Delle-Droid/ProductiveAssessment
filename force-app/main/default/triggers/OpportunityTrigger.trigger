trigger OpportunityTrigger on Opportunity (after insert, after update, after delete) {
    OpportunityTriggerHandler.updateTotalAmountOnAccount(Trigger.new, Trigger.old);
}