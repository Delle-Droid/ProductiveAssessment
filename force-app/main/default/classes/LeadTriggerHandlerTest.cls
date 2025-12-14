@isTest
private class LeadTriggerHandlerTest {
    
    @TestSetup
    static void setupData() {
        Lead lead = new Lead(
            FirstName = 'Dele',
            LastName = 'Test',
            Company = 'Company',
            Phone = '234567899',
            Email = 'dele@test.com',
            Bot_Script__c = 'ej200'
        );
        insert lead;
    }
    
    @isTest
    static void testBotScriptChangeToEj90() {
        Lead lead = [SELECT Id FROM Lead LIMIT 1];
        lead.Bot_Script__c = 'ej90';
        
        Test.startTest();
        update lead;
        Test.stopTest();
        
        System.assertNotEquals(null, LeadTriggerHandler.lastEmailsSent, 'Emails list should not be null');
        System.assertEquals(1, LeadTriggerHandler.lastEmailsSent.size(), 'One email should be sent');
    }
    
    @isTest
    static void testBotScriptNoChange() {
        Lead lead = [SELECT Id FROM Lead LIMIT 1];
        lead.FirstName = 'Dee';
        LeadTriggerHandler.lastEmailsSent = null;
        
        Test.startTest();
        update lead;
        Test.stopTest();
        
        System.assertEquals(0, Limits.getEmailInvocations(), 'No email should be sent');
    }
    
    @isTest
    static void testBotScriptChangeToEj100() {
        Lead lead = [SELECT Id FROM Lead LIMIT 1];
        lead.Bot_Script__c = 'ej100';
        LeadTriggerHandler.lastEmailsSent = null;
        
        Test.startTest();
        update lead;
        Test.stopTest();
        
        System.assertEquals(0, Limits.getEmailInvocations(), 'No email should be sent');
    }
}