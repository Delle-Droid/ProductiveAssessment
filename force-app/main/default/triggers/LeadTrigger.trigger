trigger LeadTrigger on Lead (after update) {
    LeadTriggerHandler.sendEmails(Trigger.new, Trigger.oldMap);
}