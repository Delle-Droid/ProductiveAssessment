@isTest
public without sharing class OpportunityTriggerTest {
    
    @TestSetup
    static void setupData(){
        Account acc = new Account(Name='Account 1');
        acc.Type = 'Customer - Direct';
        insert acc;
    }

    @isTest
    static void testOpportunityInsertAndUpdate(){
        Account acc = [Select Id From account LIMIT 1];
        List<Opportunity> opps = new List<Opportunity>();
        decimal totalAmount = 0;
        for(integer i =1; i <= 3 ; i++){
            Opportunity testOpp = new Opportunity();
            testOpp.Name ='Test Opp '+ i;
            testOpp.StageName='Qualification';
            testOpp.closeDate = Date.today().addDays(3);
            testOpp.amount = 400;
            totalAmount += testOpp.amount;
            testOpp.AccountId = acc.Id;
            opps.add(testOpp);
        }
        Test.startTest();
        insert opps;
        Test.stopTest();
        
        Account updatedAcc = [Select Id, Total_Amount__c From Account LIMIT 1];
        System.assertEquals(totalAmount, updatedAcc.Total_Amount__c,'Total Amount does not match updated Amount');
    }

    @isTest
    static void testDeleteOpportunity(){
        Account acc = [Select Id From account LIMIT 1];
        List<Opportunity> opps = new List<Opportunity>();
        for(integer i =1; i <= 3 ; i++){
            Opportunity testOpp = new Opportunity();
            testOpp.Name ='Test Opp '+ i;
            testOpp.StageName='Needs Analysis';
            testOpp.closeDate = Date.today().addDays(7);
            testOpp.amount = 300;
            testOpp.AccountId = acc.Id;
            opps.add(testOpp);
        }
        insert opps;

        Test.startTest();
        delete opps[0];
        Test.stopTest();

        Account updatedAcc = [Select Id, Total_Amount__c From Account LIMIT 1];
        System.assertEquals(600, updatedAcc.Total_Amount__c,'Total Amount does not match expected Amount');
    }
}